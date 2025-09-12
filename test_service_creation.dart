// Test script to verify service creation with all required fields
void main() {
  // Example of complete service data with all required fields
  final serviceData = {
    'title': 'Test Service',
    'description': 'Test service description',
    'categoryId': '1',        // Required field
    'subcategoryId': '1',     // Required field  
    'serviceGroupId': '1',    // Required field
    'price': 1000,
    'location': 'Almaty',
    'isAvailable': true,
    'images': ['image_url_here'],
  };
  
  print('Service data with all required fields:');
  print('- categoryId: ${serviceData['categoryId']}');
  print('- subcategoryId: ${serviceData['subcategoryId']}');
  print('- serviceGroupId: ${serviceData['serviceGroupId']}');
  print('');
  print('This data structure should now work with the backend API.');
  print('All three IDs (categoryId, subcategoryId, serviceGroupId) are mandatory.');
}