import 'api_service.dart';
import 'extenssion.dart';

class MyRepository {
  final ApiService _apiService = ApiService();

  Future<Map<String, dynamic>> createPrescription() async {
    try {
      // Create the raw JSON data directly
      final Map<String, dynamic> prescriptionData = {
        "SubParceiro": "DOUTORFACIL TECNOLOGIA EM SAUDE LTDA",
        "LogoURL": "https://doutorfacil.app/logo.png",
        "Medico": {
          "Nome": "Dr. John Smith",
          "Documento": "23123532020",
          "RegistroProfissional": {
            "Conselho": "CRM",
            "UF": "SP",
            "Numero": "123456"
          },
          "ReferenciaExterna": "MED-001",
          "Email": "doctor@example.com"
        },
        "Paciente": {
          "Nome": "Jane Doe",
          "Documento": "98765432100",
          "Endereco": "Rua Exemplo, 123 - Centro, São Paulo - SP, 01000-000",
          "ReferenciaExterna": "PAC-001",
          "Celular": "11999998888",
          "Email": "jubayerhhridoy@gmail.com",
          "Alergia": []
        },
        "Estabelecimento": {
          "Nome": "DoutorFácil",
          "Endereco": "Rua Exemplo, 123 - Centro, São Paulo - SP, 01000-000",
          "Contato": {
            "TelefoneComercial": "1133334444"
          }
        },
        "RegistroProntuarioEletronico": {
          "ReferenciaExterna": "CONSULTA-123",
          "TipoConsulta": "Teleconsulta"
        },
        "ReferenciaExterna": "REF-CONSULTA-123"
      };

      final response = await _apiService.post(
          'api/prescricao/iniciar',
          body: prescriptionData
      );


      return {
        'success': true,
        'data': response
      };
    } on AppException catch (e) {
      print('Error: ${e.toString()}');
      return {
        'success': false,
        'error': e.toString()
      };
    }
  }
}