import 'package:flutter/services.dart';
import 'package:flutter_js/flutter_js.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hutatsu/core/provider/quickjs_host_lib.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('committed cheerio bundle parses HTML in QuickJS', () async {
    final bundle = await rootBundle.loadString('assets/js/lnreader_cheerio.js');
    // On a Linux test host flutter_js cannot dlopen its bridge by bare
    // soname; preload the pub-cache copy first (no-op elsewhere), exactly
    // as LnReaderRuntime does before creating its runtime.
    ensureQuickJsHostLibrary();
    final rt = getJavascriptRuntime(xhr: false);
    expect(rt.evaluate(bundle).isError, isFalse);
    final r = rt.evaluate(
      "var \$=loadCheerio('<a class=x href=/1>Hi</a>'); \$('.x').text()+'|'+\$('.x').attr('href');",
    );
    expect(r.stringResult, 'Hi|/1');
  });
}
