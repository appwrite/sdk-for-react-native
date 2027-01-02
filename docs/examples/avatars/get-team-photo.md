```javascript
import { Client, Avatars } from 'react-native-appwrite';

const client = new Client()
    .setEndpoint('https://<REGION>.cloud.appwrite.io/v1') // Your API Endpoint
    .setProject('<YOUR_PROJECT_ID>'); // Your project ID

const avatars = new Avatars(client);

const result = await avatars.getTeamPhoto({
    teamId: '<TEAM_ID>',
    width: 0, // optional
    height: 0, // optional
    quality: 0, // optional
    output: 'png', // optional
});

console.log(result);
```
