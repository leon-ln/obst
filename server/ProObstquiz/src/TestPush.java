import javapns.Push;
import javapns.communication.exceptions.CommunicationException;
import javapns.communication.exceptions.KeystoreException;


public class TestPush 
{
	public static void main(String [] args) throws CommunicationException, KeystoreException
	{
		Push.alert("Push for the win!", "obstquiz_keystore.p12", "erdnis3004", false, "2b2098a3229a8e2d853a76cd822c2333d65ad16f9236df5bc3a8e22ed681e082");
	}
}
