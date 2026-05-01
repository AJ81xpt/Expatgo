class CountrySources {
  final String immigration;
  final String tax;
  final String healthcare;
  final String housing;
  final List<String> jobs;

  const CountrySources({
    required this.immigration,
    required this.tax,
    required this.healthcare,
    required this.housing,
    required this.jobs,
  });
}

final Map<String, CountrySources> sourcesByCountry = {
  'PT': CountrySources(
    immigration: 'https://vistos.mne.gov.pt/en/national-visas/general-information',
    tax: 'https://www.portaldasfinancas.gov.pt',
    healthcare: 'https://www.sns.gov.pt',
    housing: 'https://www.idealista.pt',
    jobs: [
      'https://www.linkedin.com/jobs',
      'https://www.indeed.com',
      'https://landing.jobs',
    ],
  ),
  'ES': CountrySources(
    immigration: 'https://www.inclusion.gob.es/en/web/migraciones',
    tax: 'https://sede.agenciatributaria.gob.es',
    healthcare: 'https://www.sanidad.gob.es',
    housing: 'https://www.idealista.com',
    jobs: [
      'https://www.linkedin.com/jobs',
      'https://www.indeed.es',
    ],
  ),
  'IT': CountrySources(
    immigration: 'https://vistoperitalia.esteri.it',
    tax: 'https://www.agenziaentrate.gov.it',
    healthcare: 'https://www.salute.gov.it',
    housing: 'https://www.immobiliare.it',
    jobs: [
      'https://www.linkedin.com/jobs',
      'https://www.indeed.com',
    ],
  ),
  'GR': CountrySources(
    immigration: 'https://migration.gov.gr/en',
    tax: 'https://www.aade.gr',
    healthcare: 'https://www.moh.gov.gr',
    housing: 'https://www.spitogatos.gr',
    jobs: [
      'https://www.linkedin.com/jobs',
      'https://www.indeed.com',
    ],
  ),
  'MT': CountrySources(
    immigration: 'https://identita.gov.mt',
    tax: 'https://cfr.gov.mt',
    healthcare: 'https://deputyprimeminister.gov.mt/en/health-promotion',
    housing: 'https://www.maltapark.com',
    jobs: [
      'https://www.linkedin.com/jobs',
      'https://www.indeed.com',
    ],
  ),
  'IE': CountrySources(
    immigration: 'https://www.irishimmigration.ie',
    tax: 'https://www.revenue.ie',
    healthcare: 'https://www2.hse.ie',
    housing: 'https://www.daft.ie',
    jobs: [
      'https://www.linkedin.com/jobs',
      'https://www.indeed.ie',
    ],
  ),
  'GB': CountrySources(
    immigration: 'https://www.gov.uk/browse/visas-immigration',
    tax: 'https://www.gov.uk/income-tax',
    healthcare: 'https://www.nhs.uk',
    housing: 'https://www.rightmove.co.uk',
    jobs: [
      'https://www.linkedin.com/jobs',
      'https://www.indeed.co.uk',
    ],
  ),
  'DE': CountrySources(
    immigration: 'https://www.make-it-in-germany.com/en/visa-residence',
    tax: 'https://www.bundesfinanzministerium.de',
    healthcare: 'https://www.bundesgesundheitsministerium.de',
    housing: 'https://www.immobilienscout24.de',
    jobs: [
      'https://www.arbeitsagentur.de',
      'https://www.linkedin.com/jobs',
    ],
  ),
  'NL': CountrySources(
    immigration: 'https://ind.nl/en',
    tax: 'https://www.belastingdienst.nl',
    healthcare: 'https://www.government.nl/topics/health-insurance',
    housing: 'https://www.funda.nl',
    jobs: [
      'https://www.linkedin.com/jobs',
      'https://www.indeed.nl',
    ],
  ),
  'FR': CountrySources(
    immigration: 'https://france-visas.gouv.fr',
    tax: 'https://www.impots.gouv.fr',
    healthcare: 'https://www.ameli.fr',
    housing: 'https://www.seloger.com',
    jobs: [
      'https://www.linkedin.com/jobs',
      'https://www.indeed.fr',
    ],
  ),
  'SE': CountrySources(
    immigration: 'https://www.migrationsverket.se/en.html',
    tax: 'https://www.skatteverket.se',
    healthcare: 'https://www.1177.se',
    housing: 'https://www.blocket.se',
    jobs: [
      'https://arbetsformedlingen.se',
      'https://www.linkedin.com/jobs',
    ],
  ),
  'DK': CountrySources(
    immigration: 'https://www.nyidanmark.dk/en-GB',
    tax: 'https://skat.dk',
    healthcare: 'https://www.sundhed.dk',
    housing: 'https://www.boligsiden.dk',
    jobs: [
      'https://www.jobnet.dk',
      'https://www.linkedin.com/jobs',
    ],
  ),
  'CA': CountrySources(
    immigration: 'https://www.canada.ca/en/services/immigration-citizenship.html',
    tax: 'https://www.canada.ca/en/services/taxes.html',
    healthcare: 'https://www.canada.ca/en/health-canada.html',
    housing: 'https://www.realtor.ca',
    jobs: [
      'https://www.jobbank.gc.ca',
      'https://www.linkedin.com/jobs',
    ],
  ),
  'AU': CountrySources(
    immigration: 'https://immi.homeaffairs.gov.au',
    tax: 'https://www.ato.gov.au',
    healthcare: 'https://www.health.gov.au',
    housing: 'https://www.realestate.com.au',
    jobs: [
      'https://www.seek.com.au',
      'https://www.linkedin.com/jobs',
    ],
  ),
  'NZ': CountrySources(
    immigration: 'https://www.immigration.govt.nz',
    tax: 'https://www.ird.govt.nz',
    healthcare: 'https://www.health.govt.nz',
    housing: 'https://www.trademe.co.nz/a/property',
    jobs: [
      'https://www.seek.co.nz',
      'https://www.linkedin.com/jobs',
    ],
  ),
  'AE': CountrySources(
    immigration: 'https://u.ae/en/information-and-services/visa-and-emirates-id',
    tax: 'https://tax.gov.ae',
    healthcare: 'https://mohap.gov.ae',
    housing: 'https://www.propertyfinder.ae',
    jobs: [
      'https://www.linkedin.com/jobs',
      'https://www.bayt.com',
    ],
  ),
  'MX': CountrySources(
    immigration: 'https://www.gob.mx/inm',
    tax: 'https://www.sat.gob.mx',
    healthcare: 'https://www.gob.mx/salud',
    housing: 'https://www.inmuebles24.com',
    jobs: [
      'https://www.linkedin.com/jobs',
      'https://www.indeed.com.mx',
    ],
  ),
  'PA': CountrySources(
    immigration: 'https://www.migracion.gob.pa',
    tax: 'https://dgi.mef.gob.pa',
    healthcare: 'https://www.minsa.gob.pa',
    housing: 'https://www.compreoalquile.com',
    jobs: [
      'https://www.linkedin.com/jobs',
      'https://www.indeed.com',
    ],
  ),
  'ZA': CountrySources(
    immigration: 'https://www.dha.gov.za',
    tax: 'https://www.sars.gov.za',
    healthcare: 'https://www.health.gov.za',
    housing: 'https://www.property24.com',
    jobs: [
      'https://www.careers24.com',
      'https://www.linkedin.com/jobs',
    ],
  ),
};