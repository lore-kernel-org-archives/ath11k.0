Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D82606A339
	for <ath11k@archiver.kernel.org>; Fri, 11 Dec 2026 20:51:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lUGNzzPK;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=lobfSS+N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=c4m/RLiVf21Scg/qKjF99X+H0+LO//caBc9Dv74qWlc=; b=lUGNzzPK4belWjyJvyV71wI4II
	EZPTqZHaqsiEIUw1GQ8TgW53Y2Ihn9zQfVaN1m1Nfwu5kppihK4aTJU98sFAqROIGUg+SkEq/buo1
	tKnOpw9K3AfLfd9ssX2rAMnKT8hRS1GEkkjDfLXucfa3VRX2QgX4UA+bRlKCNFb8/ZLbpHEJmK7wx
	kD21u6EeFr/ER8iPQOjzp7rvAyflRLJEhUDi1O9843eXTZyXDnwZ533e0gr2cNv8q7nYl9tXaBU6C
	QaN7ubWOpGfwCdGoxnLeKyci1MiMcDuqyf8jFfoqNBPFvpDC9aDRec9cucfz7POkNaB93WsPNimMc
	Z9GnPafA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7aO-00000001y2G-2Ukf;
	Fri, 11 Dec 2026 20:51:24 +0000
Received: from dvalin.narfation.org ([213.160.73.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7aL-00000001y0T-0g7m;
	Fri, 11 Dec 2026 20:51:23 +0000
Received: by dvalin.narfation.org (Postfix) id 345601FE13;
	Fri, 11 Dec 2026 20:51:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1797022274;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=c4m/RLiVf21Scg/qKjF99X+H0+LO//caBc9Dv74qWlc=;
	b=lobfSS+NGLFaWaT5Ef8apLBdTxznlWYSDZw0SOwMDg6lfV4M5KM8UJFYUWR15ZRkqqMr+y
	2fuJ2bN8gqFgVvLSjW/oZc5KstoCvsRNas8aDcA3UsZx+sjMZJqy6FAERpffu3q6WDOpZt
	2qDN2xT3obr9SefEQo+eSiwZxL09t8A=
From: Sven Eckelmann <sven@narfation.org>
To: Toke =?UTF-8?B?SMO4aWxhbmQtSsO4cmdlbnNlbg==?= <toke@toke.dk>
Cc: Benjamin Koerner <bk@simonwunderlich.de>, Felix Fietkau <nbd@nbd.name>,
 Lorenzo Bianconi <lorenzo@kernel.org>, Ryder Lee <ryder.lee@mediatek.com>,
 Shayne Chen <shayne.chen@mediatek.com>, Sean Wang <sean.wang@mediatek.com>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Jeff Johnson <jjohnson@kernel.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Johannes Berg <johannes@sipsolutions.net>, linux-wireless@vger.kernel.org,
 linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 ath10k@lists.infradead.org, ath11k@lists.infradead.org,
 sw@simonwunderlich.de, se@simonwunderlich.de,
 Benjamin Koerner <bk@simonwunderlich.de>,
 Harshal Gohel <hg@simonwunderlich.de>
Subject: Re: [PATCH RFC mt76-next v2 0/2] wifi: mt76: mt7996: spectrum scan / IQ
 capture support
Date: Fri, 11 Dec 2026 21:51:10 +0100
Message-ID: <2085841.yKVeVyVuyW@sven-desktop>
In-Reply-To: <87bj6rsrtp.fsf@toke.dk>
References: <20261211-spectrum-scan-v2-0-7026ec84466e@simonwunderlich.de>
 <87bj6rsrtp.fsf@toke.dk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart2333672.NgBsaNRSFp";
 micalg="pgp-sha512"; protocol="application/pgp-signature"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_125121_699496_6A53D9C7 
X-CRM114-Status: GOOD (  26.29  )
X-Spam-Score: -4.4 (----)
X-BeenThere: ath11k@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <ath11k.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/ath11k/>
List-Post: <mailto:ath11k@lists.infradead.org>
List-Help: <mailto:ath11k-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/ath11k>,
 <mailto:ath11k-request@lists.infradead.org?subject=subscribe>
Sender: "ath11k" <ath11k-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--nextPart2333672.NgBsaNRSFp
Content-Type: multipart/mixed; boundary="nextPart2264199.OBFZWjSADL";
 protected-headers="v1"
Content-Transfer-Encoding: 7Bit
From: Sven Eckelmann <sven@narfation.org>
To: Toke =?UTF-8?B?SMO4aWxhbmQtSsO4cmdlbnNlbg==?= <toke@toke.dk>
Date: Fri, 11 Dec 2026 21:51:10 +0100
Message-ID: <2085841.yKVeVyVuyW@sven-desktop>
In-Reply-To: <87bj6rsrtp.fsf@toke.dk>
MIME-Version: 1.0

This is a multi-part message in MIME format.

--nextPart2264199.OBFZWjSADL
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

On Friday, 11 December 2026 17:30:26 CET Toke H=C3=B8iland-J=C3=B8rgensen w=
rote:
> Benjamin Koerner <bk@simonwunderlich.de> writes:
>=20
> > This patch has been tested on a board using the MT7988A SoC and MT7996
> > Wi-Fi chip with a recent OpenWrt kernel (backporting took place as
> > necessary). However, the patch should just work fine in the normal
> > kernel tree.
>=20
> How did you test the affected ath drivers?

The ath drivers only seem to have naming changes which don't affect the cod=
e.=20
Build test should be enough:


$ git clone https://github.com/nbd168/wireless mt76
$ cd mt76
$ git checkout -B patch-base 07b9638ec2cb817327f1ef13e1cb1e5e56de743d
$ make allnoconfig
$ cat >> .config << "EOF"
CONFIG_DEBUG_FS=3Dy
CONFIG_NET=3Dy
CONFIG_NETDEVICES=3Dy
CONFIG_WLAN=3Dy
CONFIG_WLAN_VENDOR_ATH=3Dy
CONFIG_CFG80211=3Dy
CONFIG_CFG80211_DEBUGFS=3Dy
CONFIG_MAC80211=3Dy
CONFIG_MAC80211_DEBUGFS=3Dy
CONFIG_RELAY=3Dy
CONFIG_ATH10K=3Dy
CONFIG_ATH10K_DEBUGFS=3Dy
CONFIG_ATH10K_SPECTRAL=3Dy
CONFIG_ATH11K=3Dy
CONFIG_ATH11K_DEBUGFS=3Dy
CONFIG_ATH11K_SPECTRAL=3Dy
CONFIG_ATH9K=3Dy
CONFIG_ATH9K_DEBUGFS=3Dy
CONFIG_ATH9K_COMMON_SPECTRAL=3Dy
EOF
$ make olddefconfig
$ make -j$(nproc)
$ ./scripts/objdiff record drivers/net/wireless/ath/ath10k/*.o drivers/net/=
wireless/ath/ath11k/*.o drivers/net/wireless/ath/ath9k/*.o
$ git checkout -B patch
$ b4 shazam --single-message 20261211-spectrum-scan-v2-1-7026ec84466e@simon=
wunderlich.de
$ make -j$(nproc)
$ ./scripts/objdiff record drivers/net/wireless/ath/ath10k/*.o drivers/net/=
wireless/ath/ath11k/*.o drivers/net/wireless/ath/ath9k/*.o
$ ./scripts/objdiff diff patch-base patch
# no output - no changes in .text, .data, .rodata, modinfo, ...


Since nothing was changed in the resulting binary, there are no behavior=20
changes. If there would be something (like a swap of type and length in the=
=20
struct), then you would see a output like:

$ ./scripts/objdiff diff patch-base patch
[...]
@@ -648,7 +648,7 @@
 :      3d c0 00 00 00          cmp    $0xc0,%eax
 :      0f 87 6e 03 00 00       ja     be1 <ath10k_spectral_process_fft+0x3=
f1>
 :      8b 75 08                mov    0x8(%ebp),%esi
=2D:      c6 85 d4 fe ff ff 03    movb   $0x3,-0x12c(%ebp)
+:      c6 85 d6 fe ff ff 03    movb   $0x3,-0x12a(%ebp)
 :      8b 17                   mov    (%edi),%edx
 :      8b 47 04                mov    0x4(%edi),%eax
 :      8d 4e 1a                lea    0x1a(%esi),%ecx
@@ -660,7 +660,7 @@
 :      0f b6 4b 09             movzbl 0x9(%ebx),%ecx
 :      0f b7 f6                movzwl %si,%esi
 :      89 b5 bc fe ff ff       mov    %esi,-0x144(%ebp)
=2D:      66 89 b5 d5 fe ff ff    mov    %si,-0x12b(%ebp)
+:      66 89 b5 d4 fe ff ff    mov    %si,-0x12c(%ebp)
 :      80 f9 28                cmp    $0x28,%cl
 :      0f 84 a9 02 00 00       je     b58 <ath10k_spectral_process_fft+0x3=
68>
 :      80 f9 50                cmp    $0x50,%cl
[...]



Also something more esoteric (change in modinfo section): "Boots up in fact=
ory=20
test mode"  to "Boots up in factory test modf" would be visible:


diff -Nurd .objdiff/07b9638ec2cb8/drivers/net/wireless/ath/ath11k/core.dis =
=2Eobjdiff/4a193df1568d7/drivers/net/wireless/ath/ath11k/core.dis
=2D-- .objdiff/07b9638ec2cb8/drivers/net/wireless/ath/ath11k/core.dis      =
 2026-12-11 21:15:19.378148618 +0100
+++ .objdiff/4a193df1568d7/drivers/net/wireless/ath/ath11k/core.dis       2=
026-12-11 21:40:35.106739983 +0100
@@ -3974,7 +3974,7 @@
 :      74 65                   je     130 <__UNIQUE_ID_modinfo_563+0x3f>
 :      73 74                   jae    141 <__UNIQUE_ID_modinfo_563+0x50>
 :      20 6d 6f                and    %ch,0x6f(%ebp)
=2D:      64 65 00                fs add %ah,%gs:0x74(%ecx)
+:      64 66 00                data16 add %ah,%fs:0x74(%ecx)
=20
 000000d3 <__UNIQUE_ID_modinfo_564>:
 :      61                      popa




But it would have been nice when the spatch [1] would have been provided as=
=20
part of the commit message. Something simple like the attached one can be=20
applied with

spatch --sp-file spectrum_capture_tlv.cocci --in-place --include-headers \
  --dir .


Together with the actual manual changes, it is creating exactly the commit =
you=20
see here.

Regards,
	Sven
--nextPart2264199.OBFZWjSADL
Content-Disposition: attachment; filename="manual-changes.patch"
Content-Transfer-Encoding: 7Bit
Content-Type: text/x-patch; charset="UTF-8"; name="manual-changes.patch"

From: Sven Eckelmann <sven@narfation.org>
Date: Fri, 11 Dec 2026 21:24:30 +0100
Subject: prepare move

diff --git a/MAINTAINERS b/MAINTAINERS
index 4d56a30eb0e7f03eea4d72fa61e2481df8e06a11..65e7307dff4a361ed7246d52f1612ea38fe961ea 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -123,6 +123,7 @@ F:	include/linux/ieee80211.h
 F:	include/net/cfg80211.h
 F:	include/net/ieee80211_radiotap.h
 F:	include/net/iw_handler.h
+F:	include/net/spectrum.h
 F:	include/net/wext.h
 F:	include/uapi/linux/nl80211.h
 N:	include/uapi/linux/nl80211-.*
@@ -19639,6 +19640,7 @@ X:	include/net/cfg80211.h
 X:	include/net/ieee80211_radiotap.h
 X:	include/net/iw_handler.h
 X:	include/net/mac80211.h
+X:	include/net/spectrum.h
 X:	include/net/wext.h
 X:	net/9p/
 X:	net/batman-adv/
diff --git a/drivers/net/wireless/ath/spectral_common.h b/drivers/net/wireless/ath/spectral_common.h
index fe187c1fbeb04c2dd1160b4c4f6b8184a7ac18fa..ae3bdb3b47ba7a38fa0f22da4f179ec2390be2ca 100644
--- a/drivers/net/wireless/ath/spectral_common.h
+++ b/drivers/net/wireless/ath/spectral_common.h
@@ -14,6 +14,8 @@
  * OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.
  */
 
+#include <net/spectrum.h>
+
 #ifndef SPECTRAL_COMMON_H
 #define SPECTRAL_COMMON_H
 
@@ -25,27 +27,6 @@
  */
 #define SPECTRAL_ATH10K_MAX_NUM_BINS		256
 
-/* FFT sample format given to userspace via debugfs.
- *
- * Please keep the type/length at the front position and change
- * other fields after adding another sample type
- *
- * TODO: this might need rework when switching to nl80211-based
- * interface.
- */
-enum ath_fft_sample_type {
-	ATH_FFT_SAMPLE_HT20 = 1,
-	ATH_FFT_SAMPLE_HT20_40,
-	ATH_FFT_SAMPLE_ATH10K,
-	ATH_FFT_SAMPLE_ATH11K
-};
-
-struct fft_sample_tlv {
-	u8 type;	/* see ath_fft_sample */
-	__be16 length;
-	/* type dependent data follows */
-} __packed;
-
 struct fft_sample_ht20 {
 	struct fft_sample_tlv tlv;
 
diff --git a/include/net/spectrum.h b/include/net/spectrum.h
new file mode 100644
index 0000000000000000000000000000000000000000..0ef47d9aa119e7af5651d1b652c0985eae71a2c0
--- /dev/null
+++ b/include/net/spectrum.h
@@ -0,0 +1,24 @@
+/* SPDX-License-Identifier: ISC */
+
+#include <linux/types.h>
+
+/* Spectrum capture format given to userspace via debugfs.
+ *
+ * Please keep the type/length at the front position and change
+ * other fields after adding another sample type
+ *
+ * TODO: this might need rework when switching to nl80211-based
+ * interface.
+ */
+enum spectrum_capture_type {
+	ATH_FFT_SAMPLE_HT20 = 1,
+	ATH_FFT_SAMPLE_HT20_40,
+	ATH_FFT_SAMPLE_ATH10K,
+	ATH_FFT_SAMPLE_ATH11K,
+};
+
+struct spectrum_capture_tlv {
+	u8 type;	/* see spectrum_capture_type */
+	__be16 length;
+	/* type dependent data follows */
+} __packed;

--nextPart2264199.OBFZWjSADL
Content-Disposition: attachment; filename="spectrum_capture_tlv.cocci"
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="UTF-8"; name="spectrum_capture_tlv.cocci"

@@
@@
- struct fft_sample_tlv
+ struct spectrum_capture_tlv

--nextPart2264199.OBFZWjSADL--

--nextPart2333672.NgBsaNRSFp
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQS81G/PswftH/OW8cVND3cr0xT1ywUCaxxiPgAKCRBND3cr0xT1
y1GIAQCLRjDWXGDpIZ0+LMsrjjfgzvxHCyif9d5iTHfpMAqerQEAsACcAKYcLJl1
/KiSFZzZejD4kSE/xkIT541TRVyLaQI=
=v4m2
-----END PGP SIGNATURE-----

--nextPart2333672.NgBsaNRSFp--




