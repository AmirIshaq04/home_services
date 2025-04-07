enum CompanyTypeEnum {
  privateLimited('Private Limited Company (Pvt Ltd)'),
  publicLimited('Public Limited Company (PLC)'),
  llc('Limited Liability Company (LLC)'),
  soleProprietorship('Sole Proprietorship'),
  partnership('Partnership'),
  llp('Limited Liability Partnership (LLP)'),
  corporation('Corporation (Inc.)'),
  cooperative('Cooperative');

  final String description;
  const CompanyTypeEnum(this.description);
}
