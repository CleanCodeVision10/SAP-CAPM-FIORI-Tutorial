sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"fioriapp/test/integration/pages/BooksList.gen",
	"fioriapp/test/integration/pages/BooksObjectPage.gen",
	"fioriapp/test/integration/pages/LanguageObjectPage.gen"
], function (JourneyRunner, BooksListGenerated, BooksObjectPageGenerated, LanguageObjectPageGenerated) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('fioriapp') + '/test/flp.html#app-preview',
        pages: {
			onTheBooksListGenerated: BooksListGenerated,
			onTheBooksObjectPageGenerated: BooksObjectPageGenerated,
			onTheLanguageObjectPageGenerated: LanguageObjectPageGenerated
        },
        async: true
    });

    return runner;
});

