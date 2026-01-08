# ================================
# Kajzer Tweaks – Working GUI Base
# ================================

Add-Type -AssemblyName PresentationFramework

# --- WELCOME ---
Clear-Host
Write-Host ""
Write-Host "=====================================" -ForegroundColor Red
Write-Host "   KAJZER TWEAKS - ULTIMATE EDITION   " -ForegroundColor Red
Write-Host "=====================================" -ForegroundColor Red
Start-Sleep -Seconds 2

# --- XAML ---
[xml]$XAML = @"
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        Title="Kajzer Tweaks"
        Width="1300"
        Height="800"
        WindowStartupLocation="CenterScreen"
        Background="White">

    <Grid Margin="10">
        <Grid.RowDefinitions>
            <RowDefinition Height="60"/>
            <RowDefinition Height="*"/>
            <RowDefinition Height="60"/>
        </Grid.RowDefinitions>

        <!-- HEADER -->
        <Border Grid.Row="0" Background="#F2F2F2">
            <TextBlock Text="Kajzer Tweaks"
                       Foreground="Red"
                       FontSize="32"
                       FontWeight="Bold"
                       VerticalAlignment="Center"
                       HorizontalAlignment="Center"/>
        </Border>

        <!-- MAIN -->
        <TabControl Grid.Row="1" Margin="10">

            <!-- FPS -->
            <TabItem Header="FPS / Performance">
                <ScrollViewer>
                    <StackPanel Margin="10">
                        <TextBlock Text="FPS Core" FontSize="18" FontWeight="Bold"/>
                        <CheckBox Content="Disable Game DVR"/>
                        <CheckBox Content="Disable Fullscreen Optimizations"/>
                        <CheckBox Content="Disable Background Apps"/>
                        <CheckBox Content="High CPU Priority for Games"/>
                        <CheckBox Content="Disable Xbox Services"/>
                        <CheckBox Content="Disable Power Throttling"/>

                        <Separator Margin="10"/>

                        <TextBlock Text="CPU / GPU" FontSize="18" FontWeight="Bold"/>
                        <CheckBox Content="Enable GPU Hardware Scheduling"/>
                        <CheckBox Content="Disable VBS / Core Isolation"/>
                        <CheckBox Content="Disable Hyper-V"/>
                        <CheckBox Content="Optimize CPU Parking"/>
                        <CheckBox Content="Force Ultimate Performance Plan"/>
                    </StackPanel>
                </ScrollViewer>
            </TabItem>

            <!-- NETWORK -->
            <TabItem Header="Network / Ping">
                <ScrollViewer>
                    <StackPanel Margin="10">
                        <TextBlock Text="Latency Tweaks" FontSize="18" FontWeight="Bold"/>
                        <CheckBox Content="Disable Nagle Algorithm"/>
                        <CheckBox Content="Optimize TCP AutoTuning"/>
                        <CheckBox Content="Disable Network Throttling"/>
                        <CheckBox Content="Optimize MTU"/>

                        <Separator Margin="10"/>

                        <TextBlock Text="DNS" FontSize="18" FontWeight="Bold"/>
                        <CheckBox Content="Flush DNS Cache"/>
                        <CheckBox Content="Set Cloudflare DNS"/>
                        <CheckBox Content="Disable WiFi Power Saving"/>
                    </StackPanel>
                </ScrollViewer>
            </TabItem>

            <!-- PRIVACY -->
            <TabItem Header="Privacy">
                <ScrollViewer>
                    <StackPanel Margin="10">
                        <CheckBox Content="Disable Windows Telemetry"/>
                        <CheckBox Content="Disable Activity History"/>
                        <CheckBox Content="Disable Advertising ID"/>
                        <CheckBox Content="Disable Location Tracking"/>
                        <CheckBox Content="Disable Feedback Requests"/>
                        <CheckBox Content="Disable Bing Search"/>
                        <CheckBox Content="Disable Copilot"/>
                    </StackPanel>
                </ScrollViewer>
            </TabItem>

            <!-- SERVICES -->
            <TabItem Header="Services">
                <ScrollViewer>
                    <StackPanel Margin="10">
                        <CheckBox Content="Disable SysMain (Superfetch)"/>
                        <CheckBox Content="Disable Windows Search"/>
                        <CheckBox Content="Disable Print Spooler"/>
                        <CheckBox Content="Disable Xbox Services"/>
                        <CheckBox Content="Set Non-Essential Services to Manual"/>
                    </StackPanel>
                </ScrollViewer>
            </TabItem>

            <!-- PRESETS -->
            <TabItem Header="Presets">
                <StackPanel Margin="20">
                    <Button Name="btnGaming" Content="Apply Gaming Preset" Height="40" Margin="5"/>
                    <Button Name="btnBalanced" Content="Apply Balanced Preset" Height="40" Margin="5"/>
                    <Button Name="btnExtreme" Content="Apply Extreme Preset" Height="40" Margin="5"/>
                </StackPanel>
            </TabItem>

        </TabControl>

        <!-- APPLY -->
        <Button Grid.Row="2"
                Name="ApplyBtn"
                Content="Apply Selected Tweaks"
                Height="40"
                Width="300"
                HorizontalAlignment="Center"/>
    </Grid>
</Window>
"@

# --- LOAD WINDOW ---
$reader = New-Object System.Xml.XmlNodeReader $XAML
$Window = [Windows.Markup.XamlReader]::Load($reader)

# --- BUTTON LOGIC ---
$ApplyBtn = $Window.FindName("ApplyBtn")
$ApplyBtn.Add_Click({
    [System.Windows.MessageBox]::Show("Tweaks applied (demo).", "Kajzer Tweaks")
})

$Window.ShowDialog() | Out-Null
