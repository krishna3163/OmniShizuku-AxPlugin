<?xml version="1.0" encoding="UTF-8"?>

<AimLockConfiguration>

  <DeviceInformation>
    <PhoneModel>Any</PhoneModel>
    <OSVersion>Any</OSVersion>
    <Processor>Any</Processor>
    <RAM>Any</RAM>
    <Storage>Any</Storage>
    <GameVersion>CODM</GameVersion>
    <PackageName>com.garena.game.codm</PackageName>
  </DeviceInformation>

  <feature name="CODM" activated="true" target="com.garena.game.codm">
    <configuration>
      <aimbot>on</aimbot>
      <aimlock>on</aimlock>
      <aimfov>90</aimfov>
      <aimrednumbers>on</aimrednumbers>
      <dpi>9600</dpi>
      <anticheat>on</anticheat>
      <systemWebScripting>on</systemWebScripting>
    </configuration>
  </feature>

  <systemConfiguration>

    <processing>on</processing>

    <file>
      <headshot>on</headshot>
      <config>on</config>
      <script>on</script>
    </file>

    <headshot>
      <nocheat>on</nocheat>
    </headshot>

    <script>
      <aimlock>on</aimlock>
      <easyheadshot>on</easyheadshot>
      <nobanned>on</nobanned>
      <redDamageNumbers>on</redDamageNumbers>
    </script>

    <fps>
      <value>60</value>
    </fps>

    <hz>
      <value>90</value>
    </hz>

    <dpiScreen>
      <value>9068</value>
    </dpiScreen>

    <dpi>
      <sensitivity>9000</sensitivity>
    </dpi>

    <screen>
      <dpi>
        <value>9808</value>
      </dpi>
      <sensitivity>
        <device>pipa</device>
      </sensitivity>
    </screen>

  </systemConfiguration>

  <AimlockSettings>
    <AimFieldOfView>98</AimFieldOfView>
    <AimbotStrength>90</AimbotStrength>
    <AimLockHead>90</AimLockHead>
    <DisplayRedDamageNumbers>true</DisplayRedDamageNumbers>
    <DPI>9000</DPI>
    <FrameRate>60</FrameRate>
    <RefreshRate>90</RefreshRate>
  </AimlockSettings>

  <sensitivity>
    <sensitivityType>com.garena.game.codm-[sensitivity]</sensitivityType>
    <weapon />
    <value>9068</value>
  </sensitivity>

  <aimlock>
    <enemy>
      <target>HEAD</target>
    </enemy>
    <player id="player">
      <calculateAimTarget />
      <aimAtTarget />
      <aimbot />
      <enableAimlock />
    </player>
  </aimlock>

  <aimheadshot>
    <codm />
    <player id="player">
      <calculateAimTarget />
      <aimAtTarget />
      <aimbot />
      <enableAimHeadshot />
    </player>
  </aimheadshot>

  <aimbot>
    <codm />
  </aimbot>

  <!-- FILE REFERENCES -->
  <files>
    <file name="file.xml" />
    <file name="coding.xml" />
    <file name="config.xml" />
  </files>

  <mconfig>
    <script>aimheadshot.xml</script>
  </mconfig>

</AimLockConfiguration>