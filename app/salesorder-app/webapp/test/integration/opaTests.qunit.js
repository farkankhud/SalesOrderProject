sap.ui.require(
    [
        'sap/fe/test/JourneyRunner',
        'app/salesorder/salesorderapp/test/integration/FirstJourney',
		'app/salesorder/salesorderapp/test/integration/pages/soHeaderList',
		'app/salesorder/salesorderapp/test/integration/pages/soHeaderObjectPage'
    ],
    function(JourneyRunner, opaJourney, soHeaderList, soHeaderObjectPage) {
        'use strict';
        var JourneyRunner = new JourneyRunner({
            // start index.html in web folder
            launchUrl: sap.ui.require.toUrl('app/salesorder/salesorderapp') + '/index.html'
        });

       
        JourneyRunner.run(
            {
                pages: { 
					onThesoHeaderList: soHeaderList,
					onThesoHeaderObjectPage: soHeaderObjectPage
                }
            },
            opaJourney.run
        );
    }
);