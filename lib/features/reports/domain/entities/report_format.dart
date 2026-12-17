/// Supported export formats for generated reports.
enum ReportFormat {
  pdf('pdf', 'application/pdf'),
  excel('xlsx', 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');

  const ReportFormat(this.extension, this.mimeType);

  final String extension;
  final String mimeType;
}
