class VisaRoute {
  final String title;
  final String audience;
  final String summary;
  final String? incomeHint;
  final String note;

  const VisaRoute({
    required this.title,
    required this.audience,
    required this.summary,
    this.incomeHint,
    required this.note,
  });
}

class CountryVisaInfo {
  final String officialSourceLabel;
  final List<VisaRoute> remoteWork;
  final List<VisaRoute> work;
  final List<VisaRoute> retirement;
  final List<VisaRoute> study;
  final List<VisaRoute> longStay;

  const CountryVisaInfo({
    required this.officialSourceLabel,
    required this.remoteWork,
    required this.work,
    required this.retirement,
    required this.study,
    required this.longStay,
  });
}

const Map<String, CountryVisaInfo> visaInfoByCountry = {
  'PT': CountryVisaInfo(
    officialSourceLabel: 'AIMA / Portuguese immigration guidance',
    remoteWork: [
      VisaRoute(
        title: 'Digital nomad / remote income route',
        audience: 'Remote workers with foreign income',
        summary: 'Strong first route to research for remote workers moving to Portugal.',
        incomeHint: 'Check the current official monthly income threshold.',
        note: 'A strong fit for location-independent workers.',
      ),
    ],
    work: [
      VisaRoute(
        title: 'Work residence / employer-backed route',
        audience: 'Applicants with a Portuguese employer',
        summary: 'Best first route if you have local employment lined up.',
        note: 'Employer documentation is often important.',
      ),
    ],
    retirement: [
      VisaRoute(
        title: 'Passive income / retirement-style residence route',
        audience: 'Retirees or applicants with stable passive income',
        summary: 'Common first route for retirees and financially independent movers.',
        incomeHint: 'Check the official passive income requirement.',
        note: 'Often one of the most relevant retirement paths.',
      ),
    ],
    study: [
      VisaRoute(
        title: 'Student residence route',
        audience: 'Students',
        summary: 'Best fit for formal study in Portugal.',
        note: 'Usually needs enrollment confirmation and financial proof.',
      ),
    ],
    longStay: [
      VisaRoute(
        title: 'General long-stay residence pathway',
        audience: 'Applicants staying beyond short-stay rules',
        summary: 'Useful fallback if a more specific category does not fit.',
        note: 'Always verify the best category on the official source.',
      ),
    ],
  ),

  'ES': CountryVisaInfo(
    officialSourceLabel: 'Spanish immigration / consular guidance',
    remoteWork: [
      VisaRoute(
        title: 'Digital nomad route',
        audience: 'Remote workers and freelancers',
        summary: 'A strong first route to check for remote workers moving to Spain.',
        incomeHint: 'Check the latest official income threshold.',
        note: 'Often the main first category to review for remote work.',
      ),
    ],
    work: [
      VisaRoute(
        title: 'Work permit / employer-backed route',
        audience: 'Applicants with a Spanish employer',
        summary: 'Best place to start if you have local employment.',
        note: 'Employer sponsorship often matters.',
      ),
    ],
    retirement: [
      VisaRoute(
        title: 'Non-lucrative / passive-income style route',
        audience: 'Retirees or non-working long-stay applicants',
        summary: 'A common route for retirees and financially independent applicants.',
        incomeHint: 'Check official financial requirements.',
        note: 'Usually not intended for local employment.',
      ),
    ],
    study: [
      VisaRoute(
        title: 'Study visa / student stay route',
        audience: 'Students',
        summary: 'Best for education-based relocation.',
        note: 'Look for enrollment and proof-of-funds requirements.',
      ),
    ],
    longStay: [
      VisaRoute(
        title: 'Long-stay residence pathway',
        audience: 'Applicants staying beyond short visits',
        summary: 'Useful when the case is not clearly work, study, or retirement.',
        note: 'Use official category definitions carefully.',
      ),
    ],
  ),

  'IT': CountryVisaInfo(
    officialSourceLabel: 'Italian immigration / consular guidance',
    remoteWork: [
      VisaRoute(
        title: 'Digital nomad / remote worker route',
        audience: 'Remote workers and highly mobile professionals',
        summary: 'A useful first route to explore for remote work in Italy.',
        incomeHint: 'Check the latest official financial thresholds.',
        note: 'Rules and documentation details should be verified carefully.',
      ),
    ],
    work: [
      VisaRoute(
        title: 'Employer-sponsored work route',
        audience: 'Applicants with local employment',
        summary: 'Best starting point if moving for an Italian job.',
        note: 'Employer support and quota-related rules may matter.',
      ),
    ],
    retirement: [
      VisaRoute(
        title: 'Passive income / retirement-style long-stay route',
        audience: 'Retirees or financially independent applicants',
        summary: 'A useful route to research for non-working long-stay plans.',
        incomeHint: 'Check the current official income expectations.',
        note: 'Often better suited to passive-income applicants than local workers.',
      ),
    ],
    study: [
      VisaRoute(
        title: 'Study visa route',
        audience: 'Students',
        summary: 'Best fit for formal study in Italy.',
        note: 'Enrollment and financial evidence are commonly required.',
      ),
    ],
    longStay: [
      VisaRoute(
        title: 'General long-stay visa route',
        audience: 'Applicants staying beyond short visits',
        summary: 'Useful if your move does not fit neatly into another category.',
        note: 'Always verify exact category details officially.',
      ),
    ],
  ),

  'GR': CountryVisaInfo(
    officialSourceLabel: 'Greek migration / consular guidance',
    remoteWork: [
      VisaRoute(
        title: 'Digital nomad route',
        audience: 'Remote workers with foreign income',
        summary: 'A strong first route to check for remote workers moving to Greece.',
        incomeHint: 'Check the official income requirement.',
        note: 'Often highly relevant for location-independent applicants.',
      ),
    ],
    work: [
      VisaRoute(
        title: 'Employer-backed work residence route',
        audience: 'Applicants with Greek employment',
        summary: 'Best place to start if moving for work.',
        note: 'Employer support may be important.',
      ),
    ],
    retirement: [
      VisaRoute(
        title: 'Passive income / retirement-style route',
        audience: 'Retirees and financially independent movers',
        summary: 'A useful route to explore for non-working long stays.',
        incomeHint: 'Check financial proof requirements officially.',
        note: 'Often more relevant for retirees than general workers.',
      ),
    ],
    study: [
      VisaRoute(
        title: 'Student residence route',
        audience: 'Students',
        summary: 'Best fit for formal study plans.',
        note: 'Usually requires admission proof and funding evidence.',
      ),
    ],
    longStay: [
      VisaRoute(
        title: 'General long-stay residence path',
        audience: 'Applicants staying beyond short visitor rules',
        summary: 'Useful fallback when a more specific route is unclear.',
        note: 'Verify exact eligibility on the official source.',
      ),
    ],
  ),

  'MT': CountryVisaInfo(
    officialSourceLabel: 'Malta identity / residency guidance',
    remoteWork: [
      VisaRoute(
        title: 'Nomad residence / remote-work route',
        audience: 'Remote workers with foreign income',
        summary: 'A very relevant route to explore for remote workers moving to Malta.',
        incomeHint: 'Check the latest official income requirement.',
        note: 'Especially relevant for location-independent workers.',
      ),
    ],
    work: [
      VisaRoute(
        title: 'Employment licence / work residence route',
        audience: 'Applicants with local employment',
        summary: 'Best starting point if moving for a Maltese role.',
        note: 'Employer-backed processes are commonly important.',
      ),
    ],
    retirement: [
      VisaRoute(
        title: 'Retirement / passive-income residence path',
        audience: 'Retirees and financially independent applicants',
        summary: 'Useful for non-working long-stay applicants.',
        incomeHint: 'Check official financial requirements.',
        note: 'Often better suited to passive-income movers.',
      ),
    ],
    study: [
      VisaRoute(
        title: 'Student residence route',
        audience: 'Students',
        summary: 'Best fit for study-based relocation.',
        note: 'Usually linked to formal enrollment.',
      ),
    ],
    longStay: [
      VisaRoute(
        title: 'Long-stay residence route',
        audience: 'Applicants staying beyond short visits',
        summary: 'A useful fallback research path.',
        note: 'Verify the exact residence category officially.',
      ),
    ],
  ),

  'NL': CountryVisaInfo(
    officialSourceLabel: 'IND Dutch immigration guidance',
    remoteWork: [
      VisaRoute(
        title: 'Self-employed / entrepreneur-style route',
        audience: 'Remote workers, entrepreneurs, self-employed applicants',
        summary: 'A possible first research path for independent workers moving to the Netherlands.',
        incomeHint: 'Check current self-employed or business-related criteria officially.',
        note: 'The Netherlands may suit structured self-employed or entrepreneurial cases more than casual remote moves.',
      ),
    ],
    work: [
      VisaRoute(
        title: 'Highly skilled migrant / employer-backed route',
        audience: 'Applicants with Dutch employment',
        summary: 'Best first route if moving for a local professional role.',
        note: 'Employer sponsorship is commonly central.',
      ),
    ],
    retirement: [
      VisaRoute(
        title: 'Retirement via alternative residence planning',
        audience: 'Retirees and financially independent applicants',
        summary: 'The Netherlands may be less straightforward for pure retirement-style relocation than some other destinations.',
        note: 'Check whether another legal residence category fits your case.',
      ),
    ],
    study: [
      VisaRoute(
        title: 'Student residence permit',
        audience: 'Students',
        summary: 'Best fit for formal study in the Netherlands.',
        note: 'Look for enrollment and proof-of-funds requirements.',
      ),
    ],
    longStay: [
      VisaRoute(
        title: 'General residence permit pathway',
        audience: 'Applicants staying longer-term',
        summary: 'Useful where no simpler route applies.',
        note: 'Dutch residence categories are often quite structured.',
      ),
    ],
  ),

  'DE': CountryVisaInfo(
    officialSourceLabel: 'Make it in Germany / official immigration guidance',
    remoteWork: [
      VisaRoute(
        title: 'Freelance / self-employment route',
        audience: 'Freelancers, independent workers, some remote earners',
        summary: 'A useful first route to explore for independent workers moving to Germany.',
        incomeHint: 'Check the current official financial and business viability expectations.',
        note: 'Germany often distinguishes clearly between employees and freelancers.',
      ),
    ],
    work: [
      VisaRoute(
        title: 'Skilled worker / employer-backed route',
        audience: 'Applicants with German employment',
        summary: 'Best first route if moving for a local job.',
        note: 'Qualifications and employer support may matter.',
      ),
    ],
    retirement: [
      VisaRoute(
        title: 'Financially supported long-stay research path',
        audience: 'Retirees and passive-income applicants',
        summary: 'Germany may be less retirement-oriented than southern Europe, so category fit should be checked carefully.',
        note: 'Look at the residence rules closely on the official source.',
      ),
    ],
    study: [
      VisaRoute(
        title: 'Student visa / study residence route',
        audience: 'Students',
        summary: 'Best fit for study-based relocation.',
        note: 'Usually requires admission evidence and proof of funds.',
      ),
    ],
    longStay: [
      VisaRoute(
        title: 'Long-stay residence route',
        audience: 'Applicants staying beyond short visits',
        summary: 'A useful fallback research path.',
        note: 'Germany uses structured residence categories.',
      ),
    ],
  ),

  'FR': CountryVisaInfo(
    officialSourceLabel: 'France-Visas / official French visa guidance',
    remoteWork: [
      VisaRoute(
        title: 'Long-stay route for independent or remote-style applicants',
        audience: 'Remote workers, self-employed applicants, independent earners',
        summary: 'A useful first category to research if moving to France without local employment.',
        incomeHint: 'Check current financial requirements on the official source.',
        note: 'France may require careful matching to the correct long-stay category.',
      ),
    ],
    work: [
      VisaRoute(
        title: 'Employee work visa / residence route',
        audience: 'Applicants with French employment',
        summary: 'Best first route if moving for work in France.',
        note: 'Employer-backed processes may be central.',
      ),
    ],
    retirement: [
      VisaRoute(
        title: 'Long-stay visitor / passive-income style route',
        audience: 'Retirees and financially independent applicants',
        summary: 'A useful route to check for non-working long stays.',
        incomeHint: 'Check current proof-of-means expectations officially.',
        note: 'Often more relevant for retirees than for workers.',
      ),
    ],
    study: [
      VisaRoute(
        title: 'Student long-stay visa route',
        audience: 'Students',
        summary: 'Best fit for formal education in France.',
        note: 'Enrollment and financial proof are commonly required.',
      ),
    ],
    longStay: [
      VisaRoute(
        title: 'General long-stay residence path',
        audience: 'Applicants staying beyond short visits',
        summary: 'A useful fallback category to research.',
        note: 'Use the official source to confirm the best legal fit.',
      ),
    ],
  ),

  'IE': CountryVisaInfo(
    officialSourceLabel: 'Irish immigration guidance',
    remoteWork: [
      VisaRoute(
        title: 'Long-stay / alternative legal route research path',
        audience: 'Remote workers and independent applicants',
        summary: 'Ireland may not be as straightforward for remote-work-style relocation as some other countries, so category fit needs careful checking.',
        note: 'Use the official source to confirm whether your case fits a recognized residence route.',
      ),
    ],
    work: [
      VisaRoute(
        title: 'Employment permit route',
        audience: 'Applicants with Irish employment',
        summary: 'Best first route if moving for a job in Ireland.',
        note: 'Employer sponsorship and permit type can matter heavily.',
      ),
    ],
    retirement: [
      VisaRoute(
        title: 'Financially independent / alternative long-stay research path',
        audience: 'Retirees and passive-income applicants',
        summary: 'Ireland may require more careful case-matching for retirement-style moves.',
        note: 'Check official rules closely before planning around this.',
      ),
    ],
    study: [
      VisaRoute(
        title: 'Student permission route',
        audience: 'Students',
        summary: 'Best fit for study-based relocation.',
        note: 'Usually linked to formal education enrollment.',
      ),
    ],
    longStay: [
      VisaRoute(
        title: 'Long-stay permission route',
        audience: 'Applicants staying beyond short visits',
        summary: 'Useful fallback research path when another category is unclear.',
        note: 'Always verify exact permission type officially.',
      ),
    ],
  ),

  'GE': CountryVisaInfo(
    officialSourceLabel: 'Georgia consular / immigration guidance',
    remoteWork: [
      VisaRoute(
        title: 'Remote-work-friendly long-stay research path',
        audience: 'Remote workers and digital nomads',
        summary: 'Georgia is often attractive for remote workers, so this is a good first area to research.',
        note: 'Always verify the latest residence and entry rules.',
      ),
    ],
    work: [
      VisaRoute(
        title: 'Work / employment residence path',
        audience: 'Applicants with local employment',
        summary: 'Best starting point if moving for a Georgian employer.',
        note: 'Official rules should be checked directly.',
      ),
    ],
    retirement: [
      VisaRoute(
        title: 'Long-stay route for financially independent applicants',
        audience: 'Retirees and passive-income movers',
        summary: 'A useful category to explore for long-stay living.',
        note: 'Always verify the current residence options officially.',
      ),
    ],
    study: [
      VisaRoute(
        title: 'Study residence route',
        audience: 'Students',
        summary: 'Best fit for formal education-based relocation.',
        note: 'Usually requires official admission evidence.',
      ),
    ],
    longStay: [
      VisaRoute(
        title: 'General long-stay residence path',
        audience: 'Applicants staying beyond short visits',
        summary: 'A good general starting point for longer-term planning.',
        note: 'Georgia may be comparatively flexible, but verify the current rules.',
      ),
    ],
  ),

  'AE': CountryVisaInfo(
    officialSourceLabel: 'UAE visa and Emirates ID guidance',
    remoteWork: [
      VisaRoute(
        title: 'Remote work visa',
        audience: 'Remote workers employed abroad',
        summary: 'A key first route to research for remote workers moving to the UAE.',
        incomeHint: 'Check the current minimum income requirement officially.',
        note: 'Often one of the clearest remote-work options in the region.',
      ),
    ],
    work: [
      VisaRoute(
        title: 'Employment residence route',
        audience: 'Applicants with UAE employment',
        summary: 'Best first route if you are moving for a local role.',
        note: 'Employer sponsorship is usually central.',
      ),
    ],
    retirement: [
      VisaRoute(
        title: 'Retirement residence route',
        audience: 'Older applicants meeting financial or property criteria',
        summary: 'Potential route for eligible retirees.',
        incomeHint: 'Check current financial or property thresholds.',
        note: 'Useful long-term route for qualifying applicants.',
      ),
    ],
    study: [
      VisaRoute(
        title: 'Student residence route',
        audience: 'Students',
        summary: 'Best fit for study-based relocation.',
        note: 'Usually tied to a recognized education provider.',
      ),
    ],
    longStay: [
      VisaRoute(
        title: 'General residence options',
        audience: 'Applicants outside standard visitor rules',
        summary: 'Useful umbrella starting point for longer-term planning.',
        note: 'Use the official source to identify the exact route.',
      ),
    ],
  ),

  'QA': CountryVisaInfo(
    officialSourceLabel: 'Qatar government visa guidance',
    remoteWork: [
      VisaRoute(
        title: 'Remote-work-friendly long-stay research path',
        audience: 'Remote workers and independent applicants',
        summary: 'A useful first research direction if planning a remote-style move to Qatar.',
        note: 'Qatar may be more straightforward for employer-backed relocation than casual remote moves.',
      ),
    ],
    work: [
      VisaRoute(
        title: 'Work residence route',
        audience: 'Applicants with Qatari employment',
        summary: 'Best first route if moving for a job in Qatar.',
        note: 'Employer sponsorship is commonly central.',
      ),
    ],
    retirement: [
      VisaRoute(
        title: 'Long-stay financial route research path',
        audience: 'Retirees and financially independent applicants',
        summary: 'Check whether a suitable long-stay route exists for your case.',
        note: 'Always verify the current rules officially.',
      ),
    ],
    study: [
      VisaRoute(
        title: 'Student residence route',
        audience: 'Students',
        summary: 'Best fit for formal study-based relocation.',
        note: 'Usually requires admission and financial proof.',
      ),
    ],
    longStay: [
      VisaRoute(
        title: 'Long-stay residence options',
        audience: 'Applicants staying beyond visitor rules',
        summary: 'Useful starting point if no obvious category fits.',
        note: 'Use the official source to confirm your exact route.',
      ),
    ],
  ),

  'OM': CountryVisaInfo(
    officialSourceLabel: 'Oman police / visa guidance',
    remoteWork: [
      VisaRoute(
        title: 'Remote-work-friendly long-stay research path',
        audience: 'Remote workers and independent applicants',
        summary: 'A useful first research category for long-stay planning in Oman.',
        note: 'Always verify whether your work arrangement fits current official rules.',
      ),
    ],
    work: [
      VisaRoute(
        title: 'Employment visa route',
        audience: 'Applicants with local work in Oman',
        summary: 'Best first route if you are moving for an Omani employer.',
        note: 'Employer support is typically central.',
      ),
    ],
    retirement: [
      VisaRoute(
        title: 'Financially supported long-stay research path',
        audience: 'Retirees and financially independent applicants',
        summary: 'Useful to explore for retirement-style relocation.',
        note: 'Confirm the current route and eligibility officially.',
      ),
    ],
    study: [
      VisaRoute(
        title: 'Student visa route',
        audience: 'Students',
        summary: 'Best fit for formal study plans.',
        note: 'Usually linked to admission from a recognized institution.',
      ),
    ],
    longStay: [
      VisaRoute(
        title: 'Long-stay residence options',
        audience: 'Applicants staying beyond short visits',
        summary: 'Useful fallback research path for longer-term planning.',
        note: 'Use the official source to identify the most accurate category.',
      ),
    ],
  ),

  'US': CountryVisaInfo(
    officialSourceLabel: 'US visa / USCIS guidance',
    remoteWork: [
      VisaRoute(
        title: 'Alternative legal route research path',
        audience: 'Remote workers and independent earners',
        summary: 'The US is often less straightforward for casual remote-work-style relocation, so route matching needs care.',
        note: 'Do not assume remote work automatically fits a recognized visa category.',
      ),
    ],
    work: [
      VisaRoute(
        title: 'Employer-sponsored work visa route',
        audience: 'Applicants with US employment',
        summary: 'Best first route if you are moving for a US job.',
        note: 'Employer sponsorship is commonly central.',
      ),
    ],
    retirement: [
      VisaRoute(
        title: 'Long-stay financial planning research path',
        audience: 'Retirees and financially independent applicants',
        summary: 'The US may be less retirement-route-friendly than some other destinations.',
        note: 'Check carefully whether your case fits any recognized legal path.',
      ),
    ],
    study: [
      VisaRoute(
        title: 'Student visa route',
        audience: 'Students',
        summary: 'Best fit for formal education in the US.',
        note: 'Usually requires enrollment and funding evidence.',
      ),
    ],
    longStay: [
      VisaRoute(
        title: 'Long-stay legal route research path',
        audience: 'Applicants staying beyond short visits',
        summary: 'Useful if no other category clearly fits.',
        note: 'US immigration categories can be strict and specific.',
      ),
    ],
  ),

  'MX': CountryVisaInfo(
    officialSourceLabel: 'Mexican immigration guidance',
    remoteWork: [
      VisaRoute(
        title: 'Temporary residence path for remote workers',
        audience: 'Remote workers and independent applicants',
        summary: 'A useful first route to explore for longer-term remote living in Mexico.',
        incomeHint: 'Check the latest financial qualification rules officially.',
        note: 'Often relevant for remote workers staying beyond tourist rules.',
      ),
    ],
    work: [
      VisaRoute(
        title: 'Work-authorized temporary residence path',
        audience: 'Applicants with Mexican employment',
        summary: 'Best first route if moving for local work.',
        note: 'Employer-linked authorization may be needed.',
      ),
    ],
    retirement: [
      VisaRoute(
        title: 'Temporary or permanent residence for financially independent applicants',
        audience: 'Retirees and passive-income applicants',
        summary: 'A strong first area to research for retirement-style relocation.',
        incomeHint: 'Check official financial requirements.',
        note: 'Mexico is often popular for retirement-style moves.',
      ),
    ],
    study: [
      VisaRoute(
        title: 'Student temporary residence route',
        audience: 'Students',
        summary: 'Best fit for formal study-based relocation.',
        note: 'Admission and funding proof are commonly needed.',
      ),
    ],
    longStay: [
      VisaRoute(
        title: 'Temporary residence route',
        audience: 'Applicants staying beyond short visits',
        summary: 'A strong general starting point for longer stays.',
        note: 'Useful if your move is not a simple short visit.',
      ),
    ],
  ),

  'PA': CountryVisaInfo(
    officialSourceLabel: 'Panamanian immigration guidance',
    remoteWork: [
      VisaRoute(
        title: 'Remote-work-friendly long-stay research path',
        audience: 'Remote workers and digital nomads',
        summary: 'Useful first route to explore for remote-style relocation planning.',
        note: 'Always verify the latest route details officially.',
      ),
    ],
    work: [
      VisaRoute(
        title: 'Work permit / employment residence route',
        audience: 'Applicants with local employment',
        summary: 'Best first route if moving for work in Panama.',
        note: 'Work authorization rules can matter significantly.',
      ),
    ],
    retirement: [
      VisaRoute(
        title: 'Pensionado / retirement-style route',
        audience: 'Retirees with qualifying pension income',
        summary: 'A major first route to research for retirees moving to Panama.',
        incomeHint: 'Check official pension-income requirements.',
        note: 'Often one of the best-known Panamanian routes.',
      ),
    ],
    study: [
      VisaRoute(
        title: 'Student stay route',
        audience: 'Students',
        summary: 'Best fit for formal study plans.',
        note: 'Look for enrollment and financial proof requirements.',
      ),
    ],
    longStay: [
      VisaRoute(
        title: 'Long-stay residence route',
        audience: 'Applicants staying longer-term',
        summary: 'A useful general starting point for residence planning.',
        note: 'Verify the best fit category officially.',
      ),
    ],
  ),

  'CA': CountryVisaInfo(
    officialSourceLabel: 'Canadian immigration guidance',
    remoteWork: [
      VisaRoute(
        title: 'Long-stay planning path for remote workers',
        audience: 'Remote workers and independent earners',
        summary: 'Canada may require careful legal matching for remote-style moves, so official route selection matters.',
        note: 'Do not assume remote work alone creates a residence right.',
      ),
    ],
    work: [
      VisaRoute(
        title: 'Work permit / employer-backed route',
        audience: 'Applicants with Canadian employment',
        summary: 'Best first route if moving for work in Canada.',
        note: 'Employer sponsorship or permit category often matters.',
      ),
    ],
    retirement: [
      VisaRoute(
        title: 'Financially supported long-stay research path',
        audience: 'Retirees and financially independent applicants',
        summary: 'Canada may be less retirement-route-oriented than some other destinations.',
        note: 'Check legal residence options carefully.',
      ),
    ],
    study: [
      VisaRoute(
        title: 'Study permit route',
        audience: 'Students',
        summary: 'Best fit for formal education in Canada.',
        note: 'Usually requires school acceptance and proof of funds.',
      ),
    ],
    longStay: [
      VisaRoute(
        title: 'Long-stay legal pathway research path',
        audience: 'Applicants staying beyond short visits',
        summary: 'Useful when you need a formal long-term legal route.',
        note: 'Canada uses structured immigration categories.',
      ),
    ],
  ),

  'CR': CountryVisaInfo(
    officialSourceLabel: 'Costa Rican immigration guidance',
    remoteWork: [
      VisaRoute(
        title: 'Digital nomad / remote worker route',
        audience: 'Remote workers with foreign income',
        summary: 'A strong first route to research for remote workers moving to Costa Rica.',
        incomeHint: 'Check current official income requirements.',
        note: 'Often highly relevant for location-independent applicants.',
      ),
    ],
    work: [
      VisaRoute(
        title: 'Work authorization / employment route',
        audience: 'Applicants with local work',
        summary: 'Best first route if moving for a Costa Rican role.',
        note: 'Always verify work authorization rules carefully.',
      ),
    ],
    retirement: [
      VisaRoute(
        title: 'Retirement / pension-based residence route',
        audience: 'Retirees with qualifying income',
        summary: 'A major first route to research for retirement-focused relocation.',
        incomeHint: 'Check official pension or income thresholds.',
        note: 'Costa Rica is often popular with retirees.',
      ),
    ],
    study: [
      VisaRoute(
        title: 'Student residence path',
        audience: 'Students',
        summary: 'Best fit for study-based relocation.',
        note: 'Usually requires school admission and funding evidence.',
      ),
    ],
    longStay: [
      VisaRoute(
        title: 'Long-stay residence route',
        audience: 'Applicants staying longer-term',
        summary: 'Useful general starting point for extended living plans.',
        note: 'Confirm the exact residence category officially.',
      ),
    ],
  ),

  'CO': CountryVisaInfo(
    officialSourceLabel: 'Colombian immigration / foreign ministry guidance',
    remoteWork: [
      VisaRoute(
        title: 'Digital nomad / remote-style visa route',
        audience: 'Remote workers and independent earners',
        summary: 'A useful first route to explore for remote workers moving to Colombia.',
        incomeHint: 'Check current official financial thresholds.',
        note: 'Often relevant for longer remote stays.',
      ),
    ],
    work: [
      VisaRoute(
        title: 'Work visa / employer-backed route',
        audience: 'Applicants with Colombian employment',
        summary: 'Best first route if moving for local work.',
        note: 'Employer support can matter.',
      ),
    ],
    retirement: [
      VisaRoute(
        title: 'Retirement / passive-income style route',
        audience: 'Retirees and financially independent applicants',
        summary: 'A useful route to research for retirement-style relocation.',
        incomeHint: 'Check the official income requirement.',
        note: 'Often suited to non-working long-stay applicants.',
      ),
    ],
    study: [
      VisaRoute(
        title: 'Student visa route',
        audience: 'Students',
        summary: 'Best fit for study plans in Colombia.',
        note: 'Look for admission and financial proof requirements.',
      ),
    ],
    longStay: [
      VisaRoute(
        title: 'Long-stay visa route',
        audience: 'Applicants staying beyond short visits',
        summary: 'A good general starting point for residence planning.',
        note: 'Always verify the best fit category officially.',
      ),
    ],
  ),

  'ID': CountryVisaInfo(
    officialSourceLabel: 'Indonesian immigration guidance',
    remoteWork: [
      VisaRoute(
        title: 'Remote-work / Bali long-stay research path',
        audience: 'Remote workers and long-stay applicants',
        summary: 'A useful first category to explore for Bali or Indonesia remote living.',
        incomeHint: 'Check current official guidance for remote-income eligibility.',
        note: 'Rules can evolve, so always confirm on the official source.',
      ),
    ],
    work: [
      VisaRoute(
        title: 'Employer-backed work route',
        audience: 'Applicants with local employment',
        summary: 'Best place to start if moving for work in Indonesia.',
        note: 'Employer support is typically important.',
      ),
    ],
    retirement: [
      VisaRoute(
        title: 'Retirement / long-stay retirement path',
        audience: 'Retirees',
        summary: 'Potential route for retirees depending on age and financial profile.',
        incomeHint: 'Check official age and income requirements.',
        note: 'Verify the current category and eligibility carefully.',
      ),
    ],
    study: [
      VisaRoute(
        title: 'Student stay route',
        audience: 'Students',
        summary: 'Best for formal study plans.',
        note: 'Proof of admission and funds are often required.',
      ),
    ],
    longStay: [
      VisaRoute(
        title: 'Long-stay residence options',
        audience: 'Applicants staying beyond short visits',
        summary: 'Good general starting point if your case is not straightforward.',
        note: 'Use the official immigration site for the exact route.',
      ),
    ],
  ),

  'TH': CountryVisaInfo(
    officialSourceLabel: 'Thai immigration guidance',
    remoteWork: [
      VisaRoute(
        title: 'Remote-work-friendly long-stay route',
        audience: 'Remote workers and long-stay applicants',
        summary: 'A useful first research path for remote workers considering Thailand.',
        incomeHint: 'Check current income or company-related thresholds officially.',
        note: 'Thailand has multiple long-stay paths; verify the best category carefully.',
      ),
    ],
    work: [
      VisaRoute(
        title: 'Work visa / work permit route',
        audience: 'Applicants with Thai employment',
        summary: 'Best starting point if you have employer-backed work.',
        note: 'Work authorization and visa categories must be checked together.',
      ),
    ],
    retirement: [
      VisaRoute(
        title: 'Retirement visa route',
        audience: 'Retirees meeting age and funds rules',
        summary: 'A major route for retirement-focused relocation.',
        incomeHint: 'Check official age and financial requirements.',
        note: 'One of the best-known Thai long-stay routes.',
      ),
    ],
    study: [
      VisaRoute(
        title: 'Education visa route',
        audience: 'Students',
        summary: 'Used for formal study and some learning programs.',
        note: 'Always verify legitimacy and current rules.',
      ),
    ],
    longStay: [
      VisaRoute(
        title: 'Long-stay options',
        audience: 'Applicants staying beyond tourist rules',
        summary: 'A broader category to explore when a standard route is unclear.',
        note: 'Thailand has multiple route types; verify carefully.',
      ),
    ],
  ),

  'VN': CountryVisaInfo(
    officialSourceLabel: 'Vietnam immigration guidance',
    remoteWork: [
      VisaRoute(
        title: 'Remote-work-friendly long-stay research path',
        audience: 'Remote workers and independent earners',
        summary: 'A useful first route to explore for longer remote living in Vietnam.',
        note: 'Always verify the current official category fit.',
      ),
    ],
    work: [
      VisaRoute(
        title: 'Work permit / sponsored work route',
        audience: 'Applicants with Vietnamese employment',
        summary: 'Best first route if moving for local work.',
        note: 'Work permit rules and employer support can be important.',
      ),
    ],
    retirement: [
      VisaRoute(
        title: 'Financially supported long-stay research path',
        audience: 'Retirees and passive-income applicants',
        summary: 'Vietnam may require more careful route matching for retirement-style relocation.',
        note: 'Check the current legal residence categories carefully.',
      ),
    ],
    study: [
      VisaRoute(
        title: 'Student / study-based route',
        audience: 'Students',
        summary: 'Best fit for formal education plans.',
        note: 'Usually requires school admission and supporting documents.',
      ),
    ],
    longStay: [
      VisaRoute(
        title: 'Long-stay residence research path',
        audience: 'Applicants staying beyond short visits',
        summary: 'Useful when no obvious category fits.',
        note: 'Verify all route details officially.',
      ),
    ],
  ),

  'MY': CountryVisaInfo(
    officialSourceLabel: 'Malaysian immigration guidance',
    remoteWork: [
      VisaRoute(
        title: 'Remote-work-friendly long-stay route',
        audience: 'Remote workers and independent earners',
        summary: 'A useful first research path for remote living in Malaysia.',
        note: 'Check the latest official route structure for remote applicants.',
      ),
    ],
    work: [
      VisaRoute(
        title: 'Employment pass / work route',
        audience: 'Applicants with Malaysian employment',
        summary: 'Best first route if moving for work.',
        note: 'Employer support often matters.',
      ),
    ],
    retirement: [
      VisaRoute(
        title: 'Long-stay financial / retirement-style route',
        audience: 'Retirees and financially independent applicants',
        summary: 'A useful route to check for long-stay living in Malaysia.',
        incomeHint: 'Check the current financial thresholds officially.',
        note: 'Malaysia is often attractive for longer-term living plans.',
      ),
    ],
    study: [
      VisaRoute(
        title: 'Student pass route',
        audience: 'Students',
        summary: 'Best fit for formal study relocation.',
        note: 'Usually requires admission and document support.',
      ),
    ],
    longStay: [
      VisaRoute(
        title: 'Long-stay residence options',
        audience: 'Applicants staying longer-term',
        summary: 'A useful general planning route for extended living.',
        note: 'Always confirm exact category fit officially.',
      ),
    ],
  ),

  'SG': CountryVisaInfo(
    officialSourceLabel: 'Singapore immigration guidance',
    remoteWork: [
      VisaRoute(
        title: 'Alternative legal route research path',
        audience: 'Remote workers and independent applicants',
        summary: 'Singapore may be less straightforward for casual remote-style relocation, so route matching matters.',
        note: 'Check whether your case fits a recognized long-stay category.',
      ),
    ],
    work: [
      VisaRoute(
        title: 'Employment pass / skilled work route',
        audience: 'Applicants with Singapore employment',
        summary: 'Best first route if moving for a local professional role.',
        note: 'Employer sponsorship is often central.',
      ),
    ],
    retirement: [
      VisaRoute(
        title: 'Financially supported long-stay research path',
        audience: 'Retirees and financially independent applicants',
        summary: 'Singapore may be less retirement-route-oriented than some other destinations.',
        note: 'Check legal residence options carefully.',
      ),
    ],
    study: [
      VisaRoute(
        title: 'Student pass route',
        audience: 'Students',
        summary: 'Best fit for study in Singapore.',
        note: 'Usually requires institutional sponsorship and documentation.',
      ),
    ],
    longStay: [
      VisaRoute(
        title: 'Long-stay legal route research path',
        audience: 'Applicants staying beyond short visits',
        summary: 'Useful when no more specific category fits.',
        note: 'Singapore uses structured immigration categories.',
      ),
    ],
  ),

  'JP': CountryVisaInfo(
    officialSourceLabel: 'Japanese immigration / MOFA guidance',
    remoteWork: [
      VisaRoute(
        title: 'Remote-work-friendly research path',
        audience: 'Remote workers and independent applicants',
        summary: 'Japan may require careful matching to a valid legal route, so remote-style moves need extra checking.',
        note: 'Do not assume remote work alone creates a valid residence category.',
      ),
    ],
    work: [
      VisaRoute(
        title: 'Work status / employer-backed route',
        audience: 'Applicants with Japanese employment',
        summary: 'Best first route if moving for local work.',
        note: 'Employer sponsorship and status category matter.',
      ),
    ],
    retirement: [
      VisaRoute(
        title: 'Financially supported long-stay research path',
        audience: 'Retirees and passive-income applicants',
        summary: 'Japan may be less retirement-route-oriented than some destinations.',
        note: 'Check the current legal route options carefully.',
      ),
    ],
    study: [
      VisaRoute(
        title: 'Student status route',
        audience: 'Students',
        summary: 'Best fit for formal study in Japan.',
        note: 'Admission and document requirements are usually important.',
      ),
    ],
    longStay: [
      VisaRoute(
        title: 'Long-stay legal route research path',
        audience: 'Applicants staying beyond short visits',
        summary: 'Useful when no other category clearly fits.',
        note: 'Japan uses structured immigration categories.',
      ),
    ],
  ),

  'AU': CountryVisaInfo(
    officialSourceLabel: 'Australian immigration guidance',
    remoteWork: [
      VisaRoute(
        title: 'Alternative legal route research path',
        audience: 'Remote workers and independent applicants',
        summary: 'Australia may be less straightforward for casual remote-style relocation than some destinations.',
        note: 'Always verify whether your case fits a recognized legal route.',
      ),
    ],
    work: [
      VisaRoute(
        title: 'Skilled work / employer-sponsored route',
        audience: 'Applicants with Australian employment',
        summary: 'Best first route if moving for work in Australia.',
        note: 'Employer or skills-based pathways can matter significantly.',
      ),
    ],
    retirement: [
      VisaRoute(
        title: 'Financially supported long-stay research path',
        audience: 'Retirees and financially independent applicants',
        summary: 'Australia may require careful route matching for retirement-style moves.',
        note: 'Use the official source to verify current eligibility.',
      ),
    ],
    study: [
      VisaRoute(
        title: 'Student visa route',
        audience: 'Students',
        summary: 'Best fit for formal education-based relocation.',
        note: 'Usually requires school admission and proof of funds.',
      ),
    ],
    longStay: [
      VisaRoute(
        title: 'Long-stay legal pathway research path',
        audience: 'Applicants staying beyond short visits',
        summary: 'Useful when another category is not obvious.',
        note: 'Australian migration pathways can be structured and detailed.',
      ),
    ],
  ),

  'NZ': CountryVisaInfo(
    officialSourceLabel: 'New Zealand immigration guidance',
    remoteWork: [
      VisaRoute(
        title: 'Alternative long-stay route research path',
        audience: 'Remote workers and independent applicants',
        summary: 'New Zealand may require careful legal route matching for remote-style relocation.',
        note: 'Check the official source for valid residence options.',
      ),
    ],
    work: [
      VisaRoute(
        title: 'Work visa / employer-backed route',
        audience: 'Applicants with New Zealand employment',
        summary: 'Best first route if moving for local work.',
        note: 'Employer and category fit can matter strongly.',
      ),
    ],
    retirement: [
      VisaRoute(
        title: 'Financially supported long-stay research path',
        audience: 'Retirees and passive-income applicants',
        summary: 'New Zealand may be less straightforward for retirement-only relocation than some other destinations.',
        note: 'Verify legal long-stay options carefully.',
      ),
    ],
    study: [
      VisaRoute(
        title: 'Student visa route',
        audience: 'Students',
        summary: 'Best fit for formal study in New Zealand.',
        note: 'Look for admission and financial requirements.',
      ),
    ],
    longStay: [
      VisaRoute(
        title: 'Long-stay visa research path',
        audience: 'Applicants staying beyond short visits',
        summary: 'Useful when you need a general long-term legal path.',
        note: 'Always verify the exact category on the official source.',
      ),
    ],
  ),
};