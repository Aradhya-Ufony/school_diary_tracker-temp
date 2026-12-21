// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Asturian Asturleonese Bable Leonese (`ast`).
class AppLocalizationsAst extends AppLocalizations {
  AppLocalizationsAst([String locale = 'ast']) : super(locale);

  @override
  String get appInfoBuild => 'El númberu de construcciones';

  @override
  String get appInfoDevice => 'Modelu de dispositivu';

  @override
  String get appInfoOS => 'La versión del sistema operativo';

  @override
  String get appInfoPackage => 'Paquete';

  @override
  String get appInfoTitle => 'La información de les aplicaciones';

  @override
  String get appInfoVersion => 'La versión de la aplicación';

  @override
  String get appTitleSchoolDiary => 'SD Tracker';

  @override
  String get childrenActionGuardians => 'Los guardianos';

  @override
  String childrenGuardiansFor(Object name) {
    return 'El so padre foi un fíu de la familia de los sos padres.';
  }

  @override
  String get childrenNoGuardians =>
      'Nun hai tutores autorizados nel archivu d\'esti fíu.';

  @override
  String get childrenStatusDropped => 'El so nome ye \"Castor\".';

  @override
  String get childrenStatusPending => 'En espera';

  @override
  String get childrenStatusPicked => 'El so nome ye';

  @override
  String childrenTitle(Object routeName) {
    return 'Los neños  $routeName';
  }

  @override
  String drillChecklistAbsentTitle(Object count) {
    return 'Absent/NO EN BUS ($count)';
  }

  @override
  String drillChecklistBus(Object busNumber) {
    return 'Bus: V0';
  }

  @override
  String get drillChecklistEvacuated =>
      'La so población ye de 22 000 habitantes.';

  @override
  String drillChecklistEvacuatedProgress(
      Object evacuatedCount, Object totalCount) {
    return 'La so población ye de 22 000 habitantes.';
  }

  @override
  String get drillChecklistNoAbsentStudents => 'Nun hai estudiantes ausentes.';

  @override
  String get drillChecklistNoStudentsOnBus =>
      'Nun hai estudiantes marcados nel autobús.';

  @override
  String get drillChecklistNotOnBus => 'Nun ye en autobús.';

  @override
  String get drillChecklistOnBusNotEvacuated => 'En autobús  Non evacuáu';

  @override
  String drillChecklistOnBusTitle(Object count) {
    return 'En BUS ($count)';
  }

  @override
  String get drillChecklistProceed =>
      'El so nome ye\'l de la ciudá de Nueva York.';

  @override
  String drillChecklistRouteLive(Object routeName) {
    return 'Ruta (en directo): $routeName';
  }

  @override
  String get drillChecklistTitle =>
      'La llista de control de les forcaes d\'evacuación';

  @override
  String drillChecklistUnaccountedWarning(Object count) {
    return 'El so padre, el so padre, yera un estudiante de la escuela.';
  }

  @override
  String get drillEvidenceConfirmMessage =>
      '¿Estás segura de que quieres presentar esta sesión de perforación?';

  @override
  String get drillEvidenceConfirmSubmission =>
      'Confirmar la presentación del exerciciu';

  @override
  String get drillEvidenceDriverNotesHint =>
      'Describir la execución del exerciciu, el comportamientu de los estudiantes, los caminos de salida usados, y cualesquier excepción observada...';

  @override
  String get drillEvidenceDriverNotesLabel =>
      'Les notes del conductor (mínimu de 10 caracteres):';

  @override
  String get drillEvidenceFailed => 'La presentación fallaron';

  @override
  String get drillEvidenceMandatoryWarning =>
      'La presentación de les simulaciones de simulación ye obligatoria de por lo menos una prueba de fotografía o video.';

  @override
  String get drillEvidenceRecordVideo => 'Grabar video';

  @override
  String get drillEvidenceRetrySubmission =>
      'La so primer apaición foi nel so papel de director de la revista The New York Times.';

  @override
  String get drillEvidenceReturnToDashboard => 'El so nome ye \"Castor\"';

  @override
  String get drillEvidenceSubmitButton => 'Submit drill log';

  @override
  String get drillEvidenceSubmitting => 'Enviando el Regalu de la Forca...';

  @override
  String get drillEvidenceSuccess => 'La subordinación foi exitosa!';

  @override
  String get drillEvidenceSuccessMessage =>
      'El rexistru de les forayes d\'evacuación foi cargáu con ésitu y tien de ser aprobáu.';

  @override
  String get drillEvidenceTakePhoto => 'Ye una fotografía.';

  @override
  String get drillEvidenceTitle =>
      'La prueba de les perforaciones obligatories';

  @override
  String get drillEvidenceUploading =>
      'Encargar evidencia y datos de listes de control';

  @override
  String drillRosterBus(Object busNumber) {
    return 'Bus: V0';
  }

  @override
  String drillRosterDrillType(Object drillType) {
    return 'La so primer apaición foi nel estrenu de la cuarta temporada y la so estancia na serie enllargar hasta un total d\'once episodios.[16] N\'abandonando la serie na cuarta temporada fixo un cameo nel final de la serie al revelase la identidá de la enigmática Gossip Girl.';
  }

  @override
  String get drillRosterMarkAttendance => 'El so númberu de asistentes';

  @override
  String get drillRosterNoStudents =>
      'Nun hai estudiantes rexistrados nesta ruta.';

  @override
  String drillRosterPresentCount(Object presentCount, Object totalCount) {
    return 'Presente: $presentCount / $totalCount';
  }

  @override
  String get drillRosterProceed =>
      'El so nome ye\'l de la ciudá de Nueva York.';

  @override
  String drillRosterRoute(Object routeName) {
    return 'Ruta:';
  }

  @override
  String drillRosterSeat(Object seatNumber) {
    return 'Sesión:';
  }

  @override
  String get drillRosterSelectAll => 'Seleccione Todos';

  @override
  String get drillSummaryAdminNotesTitle => 'Noticies d\'administración';

  @override
  String drillSummaryApprovedAt(Object date) {
    return 'Aprobación a:';
  }

  @override
  String get drillSummaryApprovedAtLabel => 'Aprobáu en';

  @override
  String get drillSummaryBackToDrills =>
      'El so nome ye\'l de la ciudá de Nueva York.';

  @override
  String get drillSummaryBusNumber => 'Númeru de autobús';

  @override
  String drillSummaryConductedBy(Object name) {
    return 'El so nome ye \"V.';
  }

  @override
  String get drillSummaryDetailsTitle => 'Detalles del perforación';

  @override
  String get drillSummaryDriverNotesTitle => 'Notes del conductor';

  @override
  String get drillSummaryDuration => 'Duración';

  @override
  String drillSummaryDurationValue(Object minutes, Object seconds) {
    return 'La so primer apaición foi nel estrenu de la cuarta temporada y la so estancia na serie enllargar hasta un total d\'once episodios.[16] N\'abandonando la serie na cuarta temporada fixo un cameo nel final de la serie al revelase la identidá de la enigmática Gossip Girl.';
  }

  @override
  String get drillSummaryEndTime => 'El tiempu del fin';

  @override
  String drillSummaryEvacuatedCount(Object evacuatedCount, Object totalCount) {
    return 'La so población ye de 22 000 habitantes.';
  }

  @override
  String drillSummaryEvacuatedTime(Object time) {
    return 'La so población ye de 6 000 habitantes.';
  }

  @override
  String get drillSummaryEvidenceTitle =>
      'Los documentos de los medios de comunicación';

  @override
  String get drillSummaryGps => 'Coordenadas GPS';

  @override
  String drillSummaryGpsValue(Object lat, Object lng) {
    return 'La so primer apaición foi nel estrenu de la cuarta temporada y la so estancia na serie enllargar hasta un total d\'once episodios.[16] N\'abandonando la serie na cuarta temporada fixo un cameo nel final de la serie al revelase la identidá de la enigmática Gossip Girl.';
  }

  @override
  String drillSummaryLoadFailed(Object error, Object id) {
    return 'Nun se cargaron resúmenes de perforación pa ID #$id. $error';
  }

  @override
  String get drillSummaryNoData => 'Nun se atopen datos de les perforaciones.';

  @override
  String get drillSummaryNotOnBus => 'Nun nun autobús';

  @override
  String get drillSummaryOnBusNotEvacuated => 'En autobús - NES EVAUACIONES';

  @override
  String get drillSummaryPhotoEvidence =>
      'El so nome ye\'l de la ciudá de Nueva York.';

  @override
  String get drillSummaryRouteId => 'Identificación de ruta';

  @override
  String drillSummarySeat(Object seatNumber) {
    return 'Sesión:';
  }

  @override
  String get drillSummaryStartTime => 'El tiempu de empiezu';

  @override
  String get drillSummaryStatus => 'Estatus';

  @override
  String get drillSummaryStudentLogTitle =>
      'El día de la evacuación de los estudiantes';

  @override
  String drillSummaryTitle(Object id) {
    return 'La so primer apaición foi nel so papel nel papel de la actriz en The New York Times.';
  }

  @override
  String get drillSummaryType => 'Tipo de perforación';

  @override
  String get drillSummaryVideoEvidence => 'El video ye una prueba';

  @override
  String drillTypeBus(Object busNumber) {
    return 'Autobús $busNumber';
  }

  @override
  String get drillTypeClassification =>
      'Escueye la clasificación de les perforaciones:';

  @override
  String get drillTypeCustomHint =>
      'Entra nel tipu d\'entrenamientu d\'evacuación personalizáu...';

  @override
  String get drillTypeInvalidState => 'El vector o la ruta nun son válidos.';

  @override
  String get drillTypeNameBusFire => 'El focu del autobús';

  @override
  String get drillTypeNameDangerZone => 'La zona peligrosa';

  @override
  String get drillTypeNameDriverIncapacitation => 'Incapacidá del conductor';

  @override
  String get drillTypeNameEquipmentOrientation =>
      'Orientación del equipamientu';

  @override
  String get drillTypeNameFrontDoor => 'La puerta delantre';

  @override
  String get drillTypeNameOthers => 'Altres';

  @override
  String get drillTypeNameRearDoor => 'La puerta del postreru';

  @override
  String get drillTypeNameSideOrRoof => 'La so parte o el techu';

  @override
  String get drillTypeNameSplit => 'El so nome ye \"Castor\".';

  @override
  String get drillTypeNoRouteSelected => 'Nun se escueye ruta';

  @override
  String get drillTypePreparation => 'DIRRILLAO';

  @override
  String get drillTypeProceed => 'El procesu de la llista de los estudiantes';

  @override
  String drillTypeRoute(Object routeName) {
    return 'Ruta:';
  }

  @override
  String get drillTypeSelectRoute => 'Seleccione ruta:';

  @override
  String get drillTypeSpecifyCustom =>
      'Especificar la descripción del tipu de perforación:';

  @override
  String get drillTypeTitle => 'Seleccione el tipu de perforación';

  @override
  String get drillTypeWarning =>
      'Asegúrese de que\'l vehículu estacionase de forma segura antes de empezar a executar.';

  @override
  String get drillsAssignedVehicle => 'El veceru asignáu';

  @override
  String get drillsChecking => 'Encontrar...';

  @override
  String drillsHeader(Object id, Object type) {
    return 'El so nome ye\'l de la ciudá de Córdoba.';
  }

  @override
  String get drillsNoBusAssigned => 'Nun se asigna un autobús';

  @override
  String drillsNoDrillsRecorded(Object busNumber) {
    return 'Nun se rexistraron exercicios pa autobús $busNumber';
  }

  @override
  String get drillsNoRoutesAvailable =>
      'Nun hai rutas disponibles pa empezar un exerciciu.';

  @override
  String get drillsShowSummary =>
      'El so trabayu foi documentáu en dos llibros.';

  @override
  String get drillsStartDrill => 'Comienza la perforación';

  @override
  String drillsSubtitle(Object date, Object status) {
    return 'El so nome ye \"C.O.A\".';
  }

  @override
  String get drillsTitle => 'Les exercicios d\'evacuación';

  @override
  String get drillsVehicleOutOfService => 'El veceru fuera de serviciu';

  @override
  String get drillsVehicleOutOfServiceMessage =>
      'El veceru ye actualmente fuera de serviciu y nun puede usase pa exercicios.';

  @override
  String get driverDetailsCdlClassLabel => 'La clase CDL';

  @override
  String get driverDetailsDrivingLicenseLabel => 'Permisu de conducir';

  @override
  String driverDetailsDrivingLicenseName(Object name) {
    return 'Nombre:';
  }

  @override
  String driverDetailsDrivingLicenseNo(Object licenseNo) {
    return 'LIC: $licenseNo';
  }

  @override
  String get driverDetailsEndorsementPassenger => 'Pasaxeiros';

  @override
  String get driverDetailsEndorsementSchoolBus => 'Autobús escolar';

  @override
  String get driverDetailsEndorsementsTitle => 'El so nome ye \"C.';

  @override
  String get driverDetailsExpiryDateLabel => 'Data de caducidá';

  @override
  String get driverDetailsHolderSignature => 'El nome de la firma del titular';

  @override
  String driverDetailsId(Object driverId) {
    return 'Identificación: $driverId';
  }

  @override
  String get driverDetailsIssueDateLabel => 'Data de la emisión';

  @override
  String get driverDetailsLicenseDocTitle => 'Documentu de llicencia';

  @override
  String get driverDetailsLicenseNoLabel => 'Licencia n°';

  @override
  String get driverDetailsLicenseTitle =>
      'Les especificaciones de la llicencia';

  @override
  String get driverDetailsLicenseTypeLabel => 'Tipo de llicencia';

  @override
  String get driverDetailsOfficialSeal => 'El SEAL Oficial';

  @override
  String driverDetailsPreviewClass(Object cdlClass) {
    return 'Clasificación:';
  }

  @override
  String driverDetailsPreviewDob(Object dob) {
    return 'DOB: $dob';
  }

  @override
  String driverDetailsPreviewEndorse(Object endorsements) {
    return 'Entra:';
  }

  @override
  String driverDetailsPreviewExp(Object expiryDate) {
    return 'Exemplu: $expiryDate';
  }

  @override
  String driverDetailsPreviewLicenseNo(Object licenseNo) {
    return 'LN: $licenseNo';
  }

  @override
  String driverDetailsPreviewName(Object name) {
    return 'FN: $name';
  }

  @override
  String get driverDetailsTapToView => 'Tape pa ver el documentu DL';

  @override
  String get driverDetailsTitle => 'Detalles del conductor';

  @override
  String get dvirCategoryBusSafetySystems =>
      'Sistemes de seguridá específicos de los autobuses';

  @override
  String get dvirCategoryCouplingDevices => 'Dispositivos de acoplamientu';

  @override
  String get dvirCategoryEmergencyEquipment => 'El equipamientu d\'emerxencia';

  @override
  String get dvirCategoryHorn => 'El cornu';

  @override
  String get dvirCategoryLightingReflectors =>
      'Los aparatos de lluminación y los reflectores';

  @override
  String get dvirCategoryMirrors => 'El so nome ye \"El so nome\".';

  @override
  String get dvirCategoryParkingBrake => 'Freno de estacionamientu';

  @override
  String get dvirCategoryPassengerSeating =>
      'Les sos posiciones de pasaxeros y les sos restricciones';

  @override
  String get dvirCategoryServiceBrakes => 'Frenos de serviciu';

  @override
  String get dvirCategorySteeringMechanism => 'El mecanismu de dirección';

  @override
  String get dvirCategoryTires => 'El motor de la llámina';

  @override
  String get dvirCategoryWheelsRims => 'Les ruedes y los remes';

  @override
  String get dvirCategoryWipers => 'La so superficie total ye de 0,7 mm.';

  @override
  String get dvirPostTripCapturePhoto =>
      'La so primer apaición foi nel estrenu de la cuarta temporada y la so estancia na serie enllargar hasta un total d\'once episodios.[16] N\'abandonando la serie na cuarta temporada fixo un cameo nel final de la serie al revelase la identidá de la enigmática Gossip Girl.';

  @override
  String get dvirPostTripComplianceTitle => 'Certificación de cumplimientu';

  @override
  String get dvirPostTripDefectButton => 'DEFECT';

  @override
  String get dvirPostTripDefectWithoutPhotoTitle =>
      'La información de la información sobre los datos de la información';

  @override
  String dvirPostTripDefectWithoutPhotoWarning(Object zones) {
    return 'Alerta: Si nun hai una foto, si nun hai un defectu na zona de seguridá ($zones), ¿segúrese que quiera presentarla?';
  }

  @override
  String dvirPostTripInspectionTitle(Object busNumber) {
    return 'Inspección: Autobús $busNumber';
  }

  @override
  String get dvirPostTripNotesDefectHint =>
      'Entra detalles de la preocupación de seguridá...';

  @override
  String get dvirPostTripNotesLabel => 'Nótese (MANDATORIO DE DEFECT) y FOTÓ';

  @override
  String get dvirPostTripPhotoLabel => 'PHOTO (OPTIONAL)';

  @override
  String get dvirPostTripNotesPassedHint =>
      'Seleccionar DEFECT pa entrar detalles de la preocupación de seguridá...';

  @override
  String get dvirPostTripOdometerHeader => 'Les lletres del odómetru corriente';

  @override
  String get dvirPostTripOdometerInstructions =>
      'Entra la lectura de kilometraxe exactamente como se ve nel panel de instrumentos del autobús:';

  @override
  String get dvirPostTripOdometerLabel => 'Odométer (Míles)';

  @override
  String get dvirPostTripOdometerTitle =>
      'El tiempu de funcionamientu del vehículo';

  @override
  String get dvirPostTripOdometerWarning =>
      'Entra nel odómetru antes de proceder.';

  @override
  String get dvirPostTripPassButton => 'Pasó';

  @override
  String get dvirPostTripPhotoAttached => 'La foto atacada con ésitu.';

  @override
  String get dvirPostTripProgressLabel => 'El progresu de la inspección';

  @override
  String get dvirPostTripSignatureCaptured => 'La firma capturada.';

  @override
  String get dvirPostTripSignatureCert =>
      'Certifico que\'l presente informe de listes de control de vehículos foi completáu conforme a la normativa FMCSA 396.11.';

  @override
  String get dvirPostTripSignatureTitle =>
      'Verificación de la firma del conductor';

  @override
  String get dvirPostTripSubmitButton => 'INSPECCIÓN de la presentación';

  @override
  String get dvirPostTripSubmitSuccess => 'El eDVIR presentóse con ésitu.';

  @override
  String dvirPostTripZoneHeader(Object current, Object total) {
    return 'La zona de la zona de la zona de la zona de la zona de la zona de la zona de la zona de la zona de la zona de la zona de la zona de la zona de la zona de la zona de la zona de la zona de la zona de la zona de la zona de la zona de la zona de la zona de la zona de la zona de la zona de la zona de la zona de la zona de la zona de la zona de la zona de la zona de la zona de la zona de la zona de la zona de la zona de la zona de la zona de la zona de la zona de';
  }

  @override
  String dvirPostTripZonesProgress(Object current, Object total) {
    return 'Les zones de la UE';
  }

  @override
  String get dvirPreTripAcknowledgmentText =>
      'Reconoz que revisé\'l últimu informe de defectu presentáu y verificé les reparaciones (si hai) y afirmé que l\'autobús ye seguro pa operar.';

  @override
  String get dvirPreTripActiveMessage =>
      'El veceru ye Active y nun tien defectos abiertos.';

  @override
  String dvirPreTripActiveRoute(Object routeName) {
    return 'Ruta activa: $routeName';
  }

  @override
  String get dvirPreTripAttentionRequiredTitle => 'El so nome ye \"C.A.R\".';

  @override
  String dvirPreTripBusNumber(Object busNumber) {
    return 'Númeru de autobús: $busNumber';
  }

  @override
  String get dvirPreTripDispatchCheckTitle => 'CHECK DE DISPATCH DE VEHICLE';

  @override
  String dvirPreTripFailedToSign(Object error) {
    return 'Nun firmó: $error';
  }

  @override
  String get dvirPreTripNoPriorDefects => 'Nun se rexistraron defectos previos';

  @override
  String get dvirPreTripNoPriorDefectsMessage =>
      'El veceru foi reportáu limpiu na inspección previa de turnos post-viaxe.';

  @override
  String get dvirPreTripNoRepairsNeeded =>
      'La so primer apaición foi nel so papel nel papel de la actriz.';

  @override
  String get dvirPreTripOutOfServiceMessage =>
      'El veceru ye desempleáu pa reparaciones/manteniu.';

  @override
  String get dvirPreTripOutofServiceButton => 'Vehículos fuera de serviciu';

  @override
  String dvirPreTripReason(Object reason) {
    return 'Reason:';
  }

  @override
  String dvirPreTripRepairedDefect(Object description) {
    return 'La so primer apaición foi nel estrenu de la cuarta temporada y la so estancia na serie enllargar hasta un total d\'once episodios.[16] N\'abandonando la serie na cuarta temporada fixo un cameo nel final de la serie al revelase la identidá de la enigmática Gossip Girl.';
  }

  @override
  String get dvirPreTripReportNewDefectsButton =>
      'El so nome ye \"Castor\" (Castor).';

  @override
  String get dvirPreTripReportNewDefectsDisabled =>
      'La notificación de nuevos defectos ye desactivada mientres les reparaciones.';

  @override
  String dvirPreTripResolutionStatus(Object status) {
    return 'Estatus:';
  }

  @override
  String get dvirPreTripResolutionTitle =>
      'La Comisión de Seguridá y Seguridá de los Transportes (SEB) aprobó\'l 31 de mayu de 1998 una resolución sobre la situación de los vehículos de transporte.';

  @override
  String get dvirPreTripReturnToHomeButton =>
      'El so fíu, el so fíu, foi asesináu en 1931.';

  @override
  String get dvirPreTripSignOffTitle => 'El so nome ye \"El Corazón\".';

  @override
  String get dvirPreTripSignedSuccess => 'La verificación firmada con ésitu.';

  @override
  String get dvirPreTripSubmitVerificationButton =>
      'La so posición en materia de control de la información';

  @override
  String get dvirPreTripTitle => 'Verificación previa al viaxe';

  @override
  String dvirPreTripVehicleStatus(Object status) {
    return 'Estabilidá del vehículo: $status';
  }

  @override
  String get dvirSigDrawTitle => 'Dibuxe la firma';

  @override
  String get dvirSigPreviewLabel => 'La firma capturada:';

  @override
  String get dvirSigRedraw => 'REDRAW';

  @override
  String get dvirSigSave => 'El so nome ye \"Signature\".';

  @override
  String get dvirSigTapToDraw => 'TAP pa dibuxar firmas (requeríu)';

  @override
  String get dvirSigWatermark => 'Signar verticalmente (de baxu a arriba)';

  @override
  String get forgotPasswordCancel => 'Cancelación';

  @override
  String get forgotPasswordEmailLabel => 'El correu electrónicu';

  @override
  String get forgotPasswordInvalidEmail =>
      'Por favor, introduza un correxu electrónico válido';

  @override
  String get forgotPasswordSend => 'Enviar';

  @override
  String get forgotPasswordSuccess =>
      'Si\'l correxu electrónicu esiste, un enlace de restablecimientu foi enviáu.';

  @override
  String get genericBack => 'El so nome ye \"Castor\".';

  @override
  String get genericCancel => 'Cancelación';

  @override
  String get genericClear => 'LLEAR';

  @override
  String get genericClose =>
      'La so primer apaición foi nel estrenu de la cuarta temporada.';

  @override
  String get genericConfirm => 'Confirmar';

  @override
  String get genericEdit => 'Edición';

  @override
  String get genericError => 'Algo salió mal.';

  @override
  String get genericLoading => 'El cargáu...';

  @override
  String get genericNext => 'El siguiente';

  @override
  String get genericOk => 'Bien , ye bien .';

  @override
  String get genericRetry => 'Entraña otra vegada.';

  @override
  String get genericSuccess => 'El so ésitu';

  @override
  String homeBusLabel(Object busId) {
    return 'Bus: V0';
  }

  @override
  String get homeDispatchBlocked => 'Envíos bloqueaos';

  @override
  String get homeDispatchBlockedTitle => 'Envíos bloqueaos';

  @override
  String get homeErrorNoRoutesPreTrip =>
      'Nun hai rutas disponibles pa realizar Pre-Trip.';

  @override
  String homeFailedToStartTrip(Object error) {
    return 'Nun pudo iniciar la ruta nel servidor: $error';
  }

  @override
  String homeHi(Object name) {
    return 'Hola, V0__';
  }

  @override
  String get homeLogout => 'Logut';

  @override
  String get homeMenuAppInfo => 'La información de les aplicaciones';

  @override
  String get homeMenuDrill => 'El so nome ye \"Castor\".';

  @override
  String get homeMenuDriverDetails => 'Detalles del conductor';

  @override
  String get homeMenuLanguage => 'Llengua';

  @override
  String get homeMenuPreTrip => 'Inspección previa al viaxe';

  @override
  String get homeMenuReportDefects => 'Report Defects';

  @override
  String get homeErrorNoRoutesReportDefects =>
      'No routes available to report defects';

  @override
  String get homeNoRoutes => 'Nun hai rutas disponibles';

  @override
  String get homeReviewVerifyPreTrip => 'Revise y verifique previación';

  @override
  String get homeSearchHint => 'Les rutes de busca';

  @override
  String get homeStart => 'Comienza';

  @override
  String get homeTitle => 'Home / A casa';

  @override
  String get homeVehicleOutOfServiceDefault =>
      'El veceru ye actualmente OUT_OF_SERVICE.';

  @override
  String get homeVehicleReady =>
      'El vehículu ye preparáu y verificáu pa un funcionamientu seguro.';

  @override
  String get languageTitle => 'Llengua';

  @override
  String get loginButton => 'Entra nel sitiu web';

  @override
  String get loginEmailOrPhoneLabel => 'El númberu de correo o de teléfonu';

  @override
  String get loginErrorEnterPassword => 'Por favor, introduza la contraseña.';

  @override
  String get loginErrorEnterUsername =>
      'Por favor, introduza\'l nome d\'usuariu';

  @override
  String get loginErrorFailed => 'La entrada fallaron.';

  @override
  String get loginErrorInvalidEmailOrPhone =>
      'Por favor, introduza un email válido o númberu de teléfonu';

  @override
  String get loginForgotPassword => '¿Esqueciérate la contraseña?';

  @override
  String get loginPasswordLabel => 'Paez que la contraseña';

  @override
  String get mapChildrenTooltip => 'Los neños y tutores';

  @override
  String get mapConfirmMessage => '¿De verdad quieres cerrar el viaxe?';

  @override
  String get mapConfirmTitle => 'Confirmar';

  @override
  String get mapCurrentPosition => 'La posición actual';

  @override
  String get mapNo => 'Nun ye.';

  @override
  String get mapReconnectMessage =>
      'La actualización de la localización fallar frecuentemente, por favor, compruebe la so Internet.';

  @override
  String get mapReconnectTitle => 'Tracker';

  @override
  String get mapStop => 'El so padre foi un neñu.';

  @override
  String get mapStopping => 'El so trabayu foi un ésitu.';

  @override
  String get mapStopsTooltip => 'Les pares';

  @override
  String mapUpdatedAgo(Object seconds) {
    return 'Archiváu dende l\'orixinal, el 8 de febreru de 2009.';
  }

  @override
  String get mapWaitingGps => 'Esperando un GPS...';

  @override
  String get mapYes => 'Sí, ye cierto.';

  @override
  String get splashDriverApp => 'Aplicación del conductor';

  @override
  String get stopsActionUndo => 'La so primer apaición foi en';

  @override
  String get stopsCancelledSuccess => 'Cancelada con ésitu';

  @override
  String get stopsDefaultLabel => 'El so padre foi un neñu.';

  @override
  String get stopsGenericError =>
      'Algo salió mal, por favor intentá otra vegada.';

  @override
  String get stopsStatusComplete => 'completáu';

  @override
  String get stopsStatusDone => 'Realizada';

  @override
  String stopsSubmitCount(Object count) {
    return 'Envío ($count)';
  }

  @override
  String get stopsSubmittedSuccess => 'Envío con ésitu';

  @override
  String stopsSummary(
      Object done, Object selected, Object status, Object total) {
    return 'La so primer apaición foi nel estrenu de la cuarta temporada y la so estancia na serie enllargar hasta un total d\'once episodios.[16] N\'abandonando la serie na cuarta temporada fixo un cameo nel final de la serie al revelase la identidá de la enigmática Gossip Girl.';
  }

  @override
  String get stopsTypeDrop => 'La caída';

  @override
  String get stopsTypePick => 'Escolla';

  @override
  String stopsUndoCount(Object count) {
    return 'La so posición de control ye de 0,05 mm.';
  }

  @override
  String get stopsUndoTooltip => 'El so nome ye\'l de la provincia de Córdoba.';

  @override
  String get tripConfirmCancel => 'Cancelación';

  @override
  String get tripConfirmOk => 'Bien , ye bien .';

  @override
  String get tripConfirmTitle => 'Tracker';

  @override
  String get tripErrorLocationRequired =>
      'El permisu de localización ye necesariu pa empezar un viaxe.';

  @override
  String get homeMenuPostCrashReporting => 'La información sobre l\'accidente';

  @override
  String homeVehicleReason(Object reason) {
    return 'Reason:';
  }

  @override
  String homeVehicleStatus(Object status) {
    return 'Estatus:';
  }

  @override
  String crashLocationPickerCoords(Object lat, Object lng) {
    return 'La so primer apaición foi nel estrenu de la cuarta temporada y la so estancia na serie enllargar hasta un total d\'once episodios.[16] N\'abandonando la serie na cuarta temporada fixo un cameo nel final de la serie al revelase la identidá de la enigmática Gossip Girl.';
  }

  @override
  String get crashLocationPickerSearchHint =>
      'L\'ubicación de la busca (por exemplu, Market St)';

  @override
  String get crashLocationPickerTitle => 'Seleccione la localización nel mapa';

  @override
  String get crashLocationPickerTooltip => 'Confirmar la localización';

  @override
  String get incidentDashboardDescription =>
      'Seleccione una acción pa proceder a la xestión de incidentes o ver informes anteriores.';

  @override
  String get incidentDashboardHeadline =>
      'La información sobre los incidentes posteriores al accidente';

  @override
  String get incidentDashboardLogNew => 'Logue Nuevu Crash';

  @override
  String get incidentDashboardLogNewSubtitle =>
      'Iniciar un nuevu informe de choque pasu a pasu';

  @override
  String get incidentDashboardTitle => 'El casu posterior al accidente';

  @override
  String get incidentDashboardViewHistory => 'Vista de la hestoria';

  @override
  String get incidentDashboardViewHistorySubtitle =>
      'Vea informes de choques anteriores y l\' estatus';

  @override
  String get incidentDetailsAdminLetter => 'Carta d\'administración';

  @override
  String get incidentDetailsAlcoholCountdown =>
      'DOT Alcohol Test Countdown (2 hores de límite)';

  @override
  String get incidentDetailsBranchId => 'Identificación de la sucursal';

  @override
  String get incidentDetailsBusPlate => 'Placa de llicencia de autobús';

  @override
  String incidentDetailsCitationImpact(Object explanation) {
    return 'La tasa de cambéu de la tasa de cambéu de la tasa de cambéu de la tasa de cambéu de la tasa de cambéu de la tasa de cambéu de la tasa de cambéu de la tasa de cambéu de la tasa de cambéu de la tasa de cambéu de la tasa de cambéu de la tasa de cambéu de la tasa de cambéu de la tasa de cambéu de la tasa de cambéu de la tasa de cambéu de la tasa de cambéu de la tasa de cambéu de cambéu de la tasa de cambéu de la tasa de cambéu de cambéu de la tasa de cambéu de cambéu de la tasa de cambéu de cambéu de la tasa de cambéu de cambéu de la';
  }

  @override
  String get incidentDetailsCitationIssued => 'El condutor recibe una citación';

  @override
  String incidentDetailsCoordinates(Object lat, Object lng) {
    return 'Coordenadas: Lat $lat, Lng $lng';
  }

  @override
  String incidentDetailsCopiedToClipboard(Object title) {
    return '¡V0__ copiáu na taquilla!';
  }

  @override
  String get incidentDetailsCopyToClipboard => 'Copiar a la tabla de grabación';

  @override
  String get incidentDetailsCrashCitationInfo => 'Crash & Citation Info';

  @override
  String incidentDetailsDateTime(Object dateTime) {
    return 'Data y Hora: $dateTime';
  }

  @override
  String get incidentDetailsDoeReport => 'Informe del DOE';

  @override
  String get incidentDetailsDoeReportTitle =>
      'El Ministeriu de Defensa de la Unión (OPC)';

  @override
  String get incidentDetailsDriverNotes => 'Nota del conductor:';

  @override
  String get incidentDetailsDriverUserId =>
      'Identificación d\' Usuariu del conductor';

  @override
  String get incidentDetailsDrugCountdown =>
      'El testu de la prueba de droga DOT (8 hores de límite)';

  @override
  String get incidentDetailsFatalityOccurred => 'La muerte asocedió';

  @override
  String incidentDetailsHeaderTitle(Object id) {
    return 'Incidente #$id';
  }

  @override
  String get incidentDetailsInjuriesMedTreatment =>
      'Les lesiones que requieren tratamientu médicu';

  @override
  String get incidentDetailsLawEnforcement =>
      'Agencia de Control de la Derecha';

  @override
  String get incidentDetailsLoadFailed => 'Nun se cargaron detalles.';

  @override
  String incidentDetailsLocation(Object location) {
    return 'Lugar: $location';
  }

  @override
  String get incidentDetailsMediaAttachments => 'Los enllaces de medios';

  @override
  String incidentDetailsMediaStatus(Object status) {
    return 'Estatus:';
  }

  @override
  String get incidentDetailsNo => 'N\'otres pallabres,';

  @override
  String get incidentDetailsNoMediaAttachments => 'Nun hai fotos ni vídeos.';

  @override
  String get incidentDetailsNoStudentsOnboard =>
      'Nun hubo estudiantes marcados a bordo mientres l\'incidente.';

  @override
  String get incidentDetailsNotificationsDesc =>
      'La información de la información sobre la información de la información de la información de la información de la información de la información de la información de la información de la información de la información de la información de la información de la información de la información de la información de la información de la información de la información de la información de la información de la información de la información de la información de la información.';

  @override
  String get incidentDetailsNotificationsTitle =>
      'Notificaciones de trasmisiones';

  @override
  String get incidentDetailsOfficer => 'Los detalles del oficial';

  @override
  String get incidentDetailsPoliceReport => 'Númeru de informes de la policía';

  @override
  String get incidentDetailsPrePopulatedLetter =>
      'La carta de transmisión pre-poblada:';

  @override
  String get incidentDetailsRegulatoryBasis => 'Base reglamentaria:';

  @override
  String get incidentDetailsRouteId => 'Identificación de ruta';

  @override
  String get incidentDetailsSchoolAdminTitle =>
      'Notificación del administrador escolar';

  @override
  String get incidentDetailsStatusPending => 'En espera';

  @override
  String incidentDetailsStudentDetails(Object notes) {
    return 'Detalles: $notes';
  }

  @override
  String get incidentDetailsStudentInjured => 'Les feríes';

  @override
  String get incidentDetailsStudentNoInjury => 'Nun hai lesión.';

  @override
  String incidentDetailsStudentSeverity(Object severity) {
    return 'La gravedá:';
  }

  @override
  String incidentDetailsStudentTransportedTo(Object facility) {
    return 'Tresportáu a: $facility';
  }

  @override
  String incidentDetailsStudentsOnboard(Object count) {
    return 'Estudiantes a bordo ($count)';
  }

  @override
  String get incidentDetailsTestingRequiredTitle =>
      'Requisitos de prueba post-crash';

  @override
  String incidentDetailsTimerStatus(Object status) {
    return 'Estatus:';
  }

  @override
  String get incidentDetailsTitle => 'Los detalles del incidente';

  @override
  String get incidentDetailsVehicleTowed => 'El veceru remolcado';

  @override
  String get incidentDetailsYes => 'Sí, ye cierto.';

  @override
  String get incidentHistoryEmpty =>
      'Nun hai rexistros d\'incidentes pa\'l veceru.';

  @override
  String incidentHistoryFailed(Object error) {
    return 'Nun se recuperaron los rexistros: $error';
  }

  @override
  String incidentHistoryItemSubtitle(
      Object busNumber, Object testingStatus, Object time) {
    return 'El so nome ye\'l de la ciudá de Nueva York.';
  }

  @override
  String incidentHistoryItemTitle(Object id) {
    return 'Incidente #$id';
  }

  @override
  String get incidentHistoryTestingNotRequired => 'NESCERICIDOS';

  @override
  String get incidentHistoryTestingRequired => 'Requeríu';

  @override
  String get incidentHistoryTitle =>
      'El rexistru de los incidentes posteriores al accidente';

  @override
  String get incidentIntakeAddAnotherPhoto => 'Aumenta otra foto';

  @override
  String get incidentIntakeBadgeNumberError => 'Requisitos';

  @override
  String get incidentIntakeBadgeNumberLabel => 'Númeru de la insignia *';

  @override
  String incidentIntakeBus(Object busNumber) {
    return 'Númeru de autobús: $busNumber';
  }

  @override
  String get incidentIntakeCaptureScenePhoto =>
      'La película foi un ésitu comercial.';

  @override
  String get incidentIntakeCitationSubtitle =>
      '¿Fue emitida una citación de violación del tráficu al conductor del autobús escolar?';

  @override
  String get incidentIntakeCitationTitle => '¿Fue emitida la citación?';

  @override
  String get incidentIntakeDateTimeLabel => 'La fecha y hora del accidente *';

  @override
  String get incidentIntakeDotTestingNotRequired => 'NES MÉSTIES NESÓQUES';

  @override
  String get incidentIntakeDotTestingRequired => 'Requisitos de prueba';

  @override
  String incidentIntakeDriver(Object driverName) {
    return 'El conductor:';
  }

  @override
  String get incidentIntakeDriverNotesHint =>
      'Entra cualquier nota adicional sobre la colisión...';

  @override
  String get incidentIntakeDriverNotesTitle =>
      'Noticies d\'incidentes del conductor';

  @override
  String incidentIntakeErrorRoutePassengers(Object error) {
    return 'En casu de carga, los pasaxeros de la ruta nun pueden ser transportados.';
  }

  @override
  String get incidentIntakeEvidenceTitle =>
      'El so nome ye\'l de \"Castor\" (español).';

  @override
  String get incidentIntakeFatalitySubtitle =>
      '¿Alguna muerte asocedió como resultáu d\'este accidente?';

  @override
  String get incidentIntakeFatalityTitle => '¿Ha producíu una fatalidá?';

  @override
  String get incidentIntakeGpsLabel => 'Coordenadas GPS *';

  @override
  String get incidentIntakeHistoryTooltip => 'Vista de la hestoria';

  @override
  String get incidentIntakeInjuriesSubtitle =>
      '¿Alguna persona sufrió lesión corporal que necesitara tratamientu médicu inmediatu fuera del llugar?';

  @override
  String get incidentIntakeInjuriesTitle =>
      '¿Alcuéntrase que ye necesariu tratamientu?';

  @override
  String get incidentIntakeInjuryNotesError =>
      'Los estudios de les lesiones son obligatorios pa los estudiantes lesionaos.';

  @override
  String get incidentIntakeInjuryNotesLabel =>
      'Noticies de lesiones / Detalles (obligatorios) *';

  @override
  String get incidentIntakeInjurySeverityLabel =>
      'La gravedá de les lesiones *';

  @override
  String get incidentIntakeLawEnforcementAgencyError =>
      'Por favor, entra na agencia de seguridá.';

  @override
  String get incidentIntakeLawEnforcementAgencyLabel =>
      'La Comisión de Seguridá de la Unión Europea (CE) aprobó\'l 10 de mayu de 2012 el plan de seguridá de la Unión Europea.';

  @override
  String get incidentIntakeLawEnforcementTitle => 'La policía y la policía';

  @override
  String get incidentIntakeLocationDescError =>
      'Por favor, introduza la descripción de la ubicación.';

  @override
  String get incidentIntakeLocationDescLabel =>
      'Descripción de la ubicación (por exemplu, Market St & 5th Ave) *';

  @override
  String get incidentIntakeMedicalFacilityLabel =>
      'El so primer viaxe foi a la ciudá de Nueva York.';

  @override
  String get incidentIntakeNoMatchingStudents =>
      'Nun hai estudiantes coincidentes.';

  @override
  String get incidentIntakeNoStudentsFound => 'Nun se atoparon estudiantes.';

  @override
  String get incidentIntakeNoStudentsOnboard => 'Nun hai estudiantes a bordo.';

  @override
  String get incidentIntakeNoStudentsRoute =>
      'Nun se rexistraron estudiantes pa esta ruta.';

  @override
  String get incidentIntakeOfficerNameError =>
      'Por favor, introduza\'l nome del oficial.';

  @override
  String get incidentIntakeOfficerNameLabel => 'El nome del oficial *';

  @override
  String get incidentIntakePoliceReportNumberError =>
      'Por favor, introduza\'l númberu de informes de policía.';

  @override
  String get incidentIntakePoliceReportNumberLabel =>
      'Númeru de informe de la policía *';

  @override
  String incidentIntakeRoute(Object routeName) {
    return 'Ruta:';
  }

  @override
  String get incidentIntakeRouteDriverInfo => 'Información de ruta y conductor';

  @override
  String get incidentIntakeSearchInjuredHint => 'Buscar a un fíu heríu...';

  @override
  String get incidentIntakeSearchStudentHint => 'Estudiante de busca...';

  @override
  String get incidentIntakeSelectAll => 'El so nome ye \"El so nome\".';

  @override
  String get incidentIntakeSelectOnMap => 'SELECTOS nel mapa';

  @override
  String get incidentIntakeSeverityFatal => 'El so nome ye \"Fatal\".';

  @override
  String get incidentIntakeSeverityMinor =>
      'La so primer apaición foi nel estrenu de la cuarta temporada y la so estancia na serie enllargar hasta un total d\'once episodios.[16]';

  @override
  String get incidentIntakeSeverityModerate => 'Moderáu';

  @override
  String get incidentIntakeSeveritySevere => 'El so nome ye \"C.';

  @override
  String get incidentIntakeSeverityTitle =>
      'Les variables de gravedá de l\'accidente';

  @override
  String incidentIntakeStudentId(Object id) {
    return 'Identificación: $id';
  }

  @override
  String get incidentIntakeSubmitButton => 'Enviada de la Comisión';

  @override
  String get incidentIntakeTitle =>
      'La tasa de consumos de los accidentes posteriores';

  @override
  String get incidentIntakeTowedSubtitle =>
      '¿Alcuéntrase algún vehículu con daños que lo deshabiliten y que requieren que se remolque del llugar?';

  @override
  String get incidentIntakeTowedTitle => '¿Vehículo remolcado?';

  @override
  String get incidentIntakeWasInjured => '¿Fue heríu?';

  @override
  String dvirPreTripBusLabel(Object busNumber) {
    return 'Bus: V0';
  }

  @override
  String get dvirPreTripClose =>
      'La so primer apaición foi nel estrenu de la cuarta temporada y la so estancia na serie enllargar hasta un total d\'once episodios.[16]';

  @override
  String get dvirPreTripDriverCommentsLabel =>
      'Les observaciones del conductor / Notes (opcional)';

  @override
  String get dvirPreTripNoComments => 'Nun se añadieron comentarios.';

  @override
  String dvirPreTripReasonLabel(Object reason) {
    return 'Reason:';
  }

  @override
  String dvirPreTripRouteLabel(Object routeName) {
    return 'Ruta:';
  }

  @override
  String get dvirPreTripSigCaptured => 'La firma foi capturada con ésitu.';

  @override
  String get dvirPreTripSigMissing => 'La firma falta.';

  @override
  String get dvirPreTripSignDefectWarning =>
      'Signar pa verificar la reparación de defectos anteriores.';

  @override
  String get dvirPreTripStepSignOff => 'Signatura';

  @override
  String get dvirPreTripStepSubmit => 'Envíe';

  @override
  String get dvirPreTripStepVerify => 'Verificar';

  @override
  String get dvirPreTripTapNext => 'Por favor, toca NESTA pa proceder.';

  @override
  String get dvirPreTripVehicleOutOfService => 'El veceru nun ta en serviciu.';

  @override
  String get dvirPreTripVehicleReady =>
      'El veceru ye preparáu pa ser utilizáu.';

  @override
  String get dvirPreTripVerifiedRepairStatus =>
      'Estabilidá de reparación verificada:';

  @override
  String get dvirPreTripVerifyCheckWarning =>
      'El sistema de control de la carga de carga de los vehículos de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga de carga';

  @override
  String get dvirPreTripYourComments => 'Los sos comentarios:';

  @override
  String get countryPickerNoCountries => 'Ningún país atopóse';

  @override
  String get countryPickerSearchHint =>
      'La busca por nome de país, códigu o códigu dial...';

  @override
  String get countryPickerTitle => 'Seleccione País';

  @override
  String get mapDefaultStop => 'El so padre foi un neñu.';

  @override
  String get mapEndLocation => 'Lugar final';

  @override
  String get mapStartLocation => 'Inicio Lugar';

  @override
  String get stopsNoChangesToUndo => 'Nun hai cambeos disponibles pa deshacer.';

  @override
  String get stopsNoStopsAvailable => 'Nun hai escaeces disponibles.';

  @override
  String get depotArrivalDetectedTitle => 'Depot Arrival Detected';

  @override
  String get depotArrivalDetectedMessage =>
      'The bus is parked at the depot. Would you like to end the trip and start the mandatory sleeping child safety check now?';

  @override
  String get depotArrivalEndTripAndStartCheck => 'End Trip & Start Check';

  @override
  String get childSafetyCheckTitle => 'Mandatory Child Safety Check';

  @override
  String get childSafetyCheckTimeExpiredTitle =>
      'TIME EXPIRED - DISPATCH ALERTED';

  @override
  String get childSafetyCheckMandatoryPostRouteTitle =>
      'MANDATORY POST-ROUTE CHECK';

  @override
  String get childSafetyCheckTimeExpiredSubtitle =>
      'Submit rear inspection immediately to record compliance.';

  @override
  String get childSafetyCheckMandatoryPostRouteSubtitle =>
      'Walk down the center aisle to the rear. Inspect under all seats.';

  @override
  String get childSafetyCheckTimeRemainingHeader =>
      'Time Remaining to Inspect Bus';

  @override
  String childSafetyCheckRouteLabel(String routeName) {
    return 'Route: $routeName';
  }

  @override
  String get childSafetyCheckInspectionChecklistTitle => 'Inspection Checklist';

  @override
  String get childSafetyCheckStep1 =>
      'Turn off vehicle engine and secure parking brake.';

  @override
  String get childSafetyCheckStep2 =>
      'Walk to the rear of the bus, looking under and between every seat.';

  @override
  String get childSafetyCheckStep3 =>
      'Verify no sleeping or unattended children remain.';

  @override
  String get childSafetyCheckStep4 =>
      'Reach the back row and tap Confirm to capture rear GPS fix.';

  @override
  String get childSafetyCheckResultTitle => 'Child Inspection Result';

  @override
  String get childSafetyCheckAllClear => 'All Clear';

  @override
  String get childSafetyCheckChildFound => 'Child Found';

  @override
  String get childSafetyCheckNumberOfChildrenFound =>
      'Number of Children Found: ';

  @override
  String get childSafetyCheckChildDetailsLabel =>
      'Child details & seat location *';

  @override
  String get childSafetyCheckChildDetailsHint =>
      'e.g., Student found sleeping in Row 4 left seat. Safe and awake.';

  @override
  String get childSafetyCheckCapturingGps =>
      'Capturing Rear GPS & Submitting...';

  @override
  String get childSafetyCheckConfirmButton => 'CONFIRM REAR INSPECTION';

  @override
  String get childSafetyCheckSubmitReportButton =>
      'SUBMIT CHILD REPORT & REAR CHECK';

  @override
  String get childSafetyCheckNotesRequiredWarning =>
      'Please enter notes describing the child location.';

  @override
  String get childSafetyCheckSuccessMessage =>
      'Child Safety Check confirmed successfully. Rear GPS recorded.';

  @override
  String get childSafetyCheckChildReportedDialogTitle =>
      'Child Reported on Bus';

  @override
  String get childSafetyCheckChildReportedDialogBody =>
      'School dispatch and supervisors have been alerted immediately.\n\nPlease stay with the student and follow district emergency protocol. Do not leave the vehicle until authorized.';

  @override
  String get childSafetyCheckAcknowledgeProceedButton =>
      'Acknowledge & Proceed';

  @override
  String get homeMenuChildSafetyCheck => 'Child Safety Check';

  @override
  String get childSafetyAwayWarningTitle => 'Away from Depot Location';

  @override
  String get childSafetyAwayWarningBody =>
      'You are not at the depot location. Please go to the depot location and perform the Child Safety Check there.';

  @override
  String get childSafetyOptionOk => 'OK';

  @override
  String get childSafetyOptionMarkHere => 'No, Mark Here Only';

  @override
  String get childSafetyConfirmAwayTitle =>
      'Warning: Marking Away from Location';

  @override
  String get childSafetyConfirmAwayBody =>
      'You are about to mark the Child Safety Check away from the designated depot location. Are you sure you want to proceed?';

  @override
  String get childSafetyOptionCancel => 'Cancel';
}
