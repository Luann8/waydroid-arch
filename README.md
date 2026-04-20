<h1>Guia de Instalação do Waydroid no Garuda Linux (Arch)</h1>

<p>Este guia detalha os passos necessários para configurar o Waydroid, permitindo rodar aplicações Android nativamente no Linux utilizando containers.</p>

<hr>

<h2>1. Preparação do Kernel</h2>
<p>O Waydroid necessita dos módulos <code>binder</code> e <code>ashmem</code>. No Garuda (Kernel Zen), estes módulos já estão presentes, mas precisas dos headers instalados:</p>
<pre><code>sudo pacman -S linux-zen-headers</code></pre>

<h2>2. Instalação do Waydroid</h2>
<p>Instala o pacote principal via repositórios oficiais:</p>
<pre><code>sudo pacman -S waydroid</code></pre>

<h2>3. Inicialização do Android (Imagens)</h2>
<p>Para ter acesso à Google Play Store e serviços do Google, utiliza a flag <b>GAPPS</b>:</p>
<pre><code>sudo waydroid init -s GAPPS</code></pre>

<h2>4. Gestão do Serviço</h2>
<p>O Waydroid funciona através de um serviço de container que deve estar ativo:</p>
<pre><code># Habilitar e iniciar agora
sudo systemctl enable --now waydroid-container</code></pre>

<h2>5. Configuração de Rede e Firewall</h2>
<p>Se o Android ficar sem internet, é necessário permitir o tráfego na interface do Waydroid:</p>
<pre><code>sudo ufw allow in on waydroid0
sudo ufw allow out on waydroid0
sudo ufw route allow in on waydroid0
sudo ufw route allow out on waydroid0</code></pre>

<h2>6. Certificação da Google Play Store</h2>
<p>Como o dispositivo não é "oficial", a Play Store pode aparecer como não certificada. Para resolver:</p>
<ol>
    <li>Obtém o teu ID de serviço:
        <pre><code>sudo waydroid shell
ANDROID_RUNTIME_ROOT=/apex/com.android.runtime ANDROID_DATA=/data ANDROID_TZDATA_ROOT=/apex/com.android.tzdata ANDROID_I18N_ROOT=/apex/com.android.i18n sqlite3 /data/data/com.google.android.gsf/databases/gservices.db "select * from main where name = 'android_id';"</code></pre>
    </li>
    <li>Copia o ID numérico gerado.</li>
    <li>Acede a <a href="https://www.google.com/android/uncertified/">google.com/android/uncertified/</a> e regista o ID.</li>
    <li>Aguardas cerca de 10 a 20 minutos e a Play Store funcionará.</li>
</ol>

<hr>

<h3>Notas Importantes:</h3>
<ul>
    <li><b>Wayland:</b> O Waydroid requer uma sessão Wayland (GNOME, KDE Plasma 6 ou Sway).</li>
    <li><b>NVIDIA:</b> GPUs NVIDIA podem apresentar problemas de renderização (prefere GPUs AMD ou Intel).</li>
    <li><b>Kernel:</b> Se usas o kernel <code>linux-lts</code>, instala <code>linux-lts-headers</code>.</li>
</ul>
