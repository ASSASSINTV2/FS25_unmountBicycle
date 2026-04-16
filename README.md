# Deutsch

## 🚲 LS25 – Bicycle Unmount Script

Dieses Script erweitert den Landwirtschafts‑Simulator 25 um eine eigene Eingabeaktion, mit der ein dynamisch montiertes Fahrrad direkt vom Fahrzeug aus gelöst werden kann.  
Es ist speziell für Mods gedacht, die Fahrradträger oder Transportgestelle verwenden, die auf `DynamicMountAttacher` basieren.

---

## ✨ Features

- Fügt die InputAction **UNMOUNT_BICYCLE** hinzu  
- Zeigt einen **lokalisierten HUD‑Hinweis**, sobald ein Fahrrad montiert ist  
- Löst das Fahrrad per Tastendruck direkt vom Fahrzeug  
- Funktioniert vollständig clientseitig  
- Saubere Integration in das LS25‑Input‑System  
- Kompatibel mit allen Fahrzeugen, die `DynamicMountAttacher` nutzen

---

## 🛠️ Funktionsweise

Das Script registriert beim Laden des Fahrzeugs eine eigene Eingabeaktion.  
Sobald der Spieler im Fahrzeug sitzt und ein Fahrrad montiert ist:

- erscheint ein Hinweis im F1‑Hilfemenü  
- der Spieler kann das Fahrrad mit der zugewiesenen Taste lösen  
- falls kein Fahrrad montiert ist, wird eine kurze Benachrichtigung angezeigt

---

## 📁 Einbindung in Mods

1. Script in den Mod‑Ordner legen (z. B. `scripts/unmountBicycle.lua`)
2. In der `modDesc.xml` registrieren:
   ```xml
   <extraSourceFiles>
       <sourceFile filename="scripts/unmountBicycle.lua" />
   </extraSourceFiles>
   
   <specializations>
       <specialization name="unmountBicycle" />
   </specializations>
   
   <actions>
	   <action name="UNMOUNT_BICYCLE" category="GENERAL" input="KEY_U"/>
   </actions>
   
	 <inputBindings>
	   <action name="UNMOUNT_BICYCLE">
		   <binding device="KB_MOUSE_DEFAULT" input="KEY_U" />
	   </action>
	 </inputBindings>
   
   <vehicleTypes>
		  <type name="bicycleTransportRack" parent="implement" filename="$dataS/scripts/vehicles/Vehicle.lua">
			  <specialization name="dynamicMountAttacher" />
			  <specialization name="unmountBicycle" />
		  </type>
	 </vehicleTypes>

   <l10n>
		   <text name="input_UNMOUNT_BICYCLE"> <en>Release Bicycle</en>				<de>Fahrrad lösen</de>						<fr>Détacher le vélo</fr> 							</text>
		  <text name="unmountBicycle_noBike"> <en>No assembled bike found</en>		<de>Kein montiertes Fahrrad gefunden</de>	<fr>Aucun vélo assemblé trouvé</fr> 				</text>
		  <text name="unmountBicycle_hint"> 	<en>Press button to release bike</en>	<de>Taste drücken, um Fahrrad zu lösen</de>	<fr>Appuyez sur le bouton pour libérer le vélo</fr> </text>
   </l10n>

3. In der Fahrzeug‑XML die Spezialisierung hinzufügen:
   ```xml
   <vehicle type="bicycleTransportRack" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="../../../../shared/xml/schema/vehicle.xsd">


# English

## 🚲 FS25 – Bicycle Unmount Script

This script extends Farming Simulator 25 by adding a custom input action that allows the player to detach a dynamically mounted bicycle directly from the vehicle.
It is specifically designed for mods that use bicycle racks or transport frames based on the `DynamicMountAttacher` system.

---

## ✨ Features

- Adds the input action UNMOUNT_BICYCLE
- Displays a localized HUD hint when a bicycle is mounted
- Allows detaching the bicycle directly from the vehicle via key press
- Fully client‑side functionality
- Clean integration into the LS25 input system
- Compatible with all vehicles using `DynamicMountAttacher`

---

## 🛠️ How It Works

The script registers a custom input action when the vehicle loads.
Once the player is seated in the vehicle and a bicycle is mounted:

- a hint appears in the F1 help menu
- the player can release the bicycle using the assigned key
- if no bicycle is mounted, a short notification is shown

---

## 📁 Integration Into Mods

1. Place the script inside your mod folder (e.g. `scripts/unmountBicycle.lua`)
2. Register it inside your `modDesc.xml`:
   ```xml
   <extraSourceFiles>
       <sourceFile filename="scripts/unmountBicycle.lua" />
   </extraSourceFiles>
   
   <specializations>
     <specialization name="unmountBicycle" />
   </specializations>
   
   <actions>
	   <action name="UNMOUNT_BICYCLE" category="GENERAL" input="KEY_U"/>
	 </actions>
   
	 <inputBindings>
	   <action name="UNMOUNT_BICYCLE">
		   <binding device="KB_MOUSE_DEFAULT" input="KEY_U" />
	   </action>
	 </inputBindings>
   
   <vehicleTypes>
		  <type name="bicycleTransportRack" parent="implement" filename="$dataS/scripts/vehicles/Vehicle.lua">
			  <specialization name="dynamicMountAttacher" />
			  <specialization name="unmountBicycle" />
		  </type>
	 </vehicleTypes>

   <l10n>
		   <text name="input_UNMOUNT_BICYCLE"> <en>Release Bicycle</en>				<de>Fahrrad lösen</de>						<fr>Détacher le vélo</fr> 							</text>
		  <text name="unmountBicycle_noBike"> <en>No assembled bike found</en>		<de>Kein montiertes Fahrrad gefunden</de>	<fr>Aucun vélo assemblé trouvé</fr> 				</text>
		  <text name="unmountBicycle_hint"> 	<en>Press button to release bike</en>	<de>Taste drücken, um Fahrrad zu lösen</de>	<fr>Appuyez sur le bouton pour libérer le vélo</fr> </text>
   </l10n>

3. Add the specialization inside your vehicle XML:
   ```xml
   <vehicle type="bicycleTransportRack" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="../../../../shared/xml/schema/vehicle.xsd">
