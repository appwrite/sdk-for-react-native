```javascript
import { Client, Teams } from 'react-native-appwrite';

const client = new Client()
    .setEndpoint('https://<REGION>.cloud.appwrite.io/v1') // Your API Endpoint
    .setProject('<YOUR_PROJECT_ID>'); // Your project ID

const teams = new Teams(client);

const result = await teams.updateSSORequired({
    teamId: '<TEAM_ID>',
    required: false,
    duration: 0, // optional
});

console.log(result);
```
