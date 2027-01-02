```javascript
import { Client, Account } from 'react-native-appwrite';

const client = new Client()
    .setEndpoint('https://<REGION>.cloud.appwrite.io/v1') // Your API Endpoint
    .setProject('<YOUR_PROJECT_ID>'); // Your project ID

const account = new Account(client);

account.createSSOSession({
    providerId: '<PROVIDER_ID>',
    success: 'https://example.com', // optional
    failure: 'https://example.com', // optional
    state: '<STATE>', // optional
});
```
