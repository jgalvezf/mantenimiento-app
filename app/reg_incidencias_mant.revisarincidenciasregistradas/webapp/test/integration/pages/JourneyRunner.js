sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"regincidenciasmant/revisarincidenciasregistradas/test/integration/pages/IncidentsList",
	"regincidenciasmant/revisarincidenciasregistradas/test/integration/pages/IncidentsObjectPage"
], function (JourneyRunner, IncidentsList, IncidentsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('regincidenciasmant/revisarincidenciasregistradas') + '/test/flpSandbox.html#regincidenciasmantrevisarincid-tile',
        pages: {
			onTheIncidentsList: IncidentsList,
			onTheIncidentsObjectPage: IncidentsObjectPage
        },
        async: true
    });

    return runner;
});

