Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFF2C606A33C
	for <ath11k@archiver.kernel.org>; Thu, 17 Dec 2026 14:51:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eqh8qzWf;
	dkim=pass (2048-bit key) header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=yoqHkgqH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BIa/w0BNDkM7LgMypTNORLj7eq1TNwnCRAFRJCgpxX4=; b=eqh8qzWf1zUzGp
	Rj9THoVaGWE9+nsdvBAunMToIkVVFoF0akun7H/81lUPMiValqSb4X73pN6wOY6Q9BnPPgIoEEPy2
	lCqVR3UtruT/GSwi41iVpmob5JpoNs5UcHuPfWz8haErVEAqQgi7DnL6g81S/NitNEWr1hWaE+qcy
	Q9ODk8PR7UsDOB7G90AbZ4jTnrqFJLOuRHCBwUuh/4zpjPjQD4K7vTzi9BYklcGL9wGFUkGOrVLUa
	COAMlskpPZLxSBvUKIbiLavJvxtRAWIAJ+tHZzNtRaVQWzbDtrO6GG9bBBjiN826XvCM9Xzdy5x17
	WcIhOXzG2bfrXEZKhPDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCpH-0000000H7hH-0Ra1;
	Thu, 17 Dec 2026 14:51:23 +0000
Received: from mail.simonwunderlich.de ([2a01:4f8:c17:e8c0::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCpD-0000000H7fg-3bKO;
	Thu, 17 Dec 2026 14:51:21 +0000
Received: by mail.simonwunderlich.de (Postfix) id BEE56FA0B2;
	Thu, 17 Dec 2026 15:51:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=simonwunderlich.de;
	s=09092022; t=1797519075;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BIa/w0BNDkM7LgMypTNORLj7eq1TNwnCRAFRJCgpxX4=;
	b=yoqHkgqHzlCk/8Lbubuht0nqsKdXuWL7rw5ng5ceHG4fmO1q08L+QOmJpeGZGsbP2scl6+
	JBK8wcviosVGR2B9eQZmgrRM+bJT3gfVAljFxfG97aBNprDQigoNx77w6f972esJpWXCWY
	GqMgyHlNvzSL5vx6aRXgOAQqRlIdeUkMPBgQkkkVWRufiRTE1eCv4lEh8ybz2mt03axymu
	u/qyffe4sfrBq49fBIEbkPGIsVj2C3u+sIJ2zEaYVtbVF+RWCzD7TJL7zWD3Mx1GPBTh5D
	K0Qh/6GJ9l5KgF8v2+gi5UMj8UjPWzUvYNzgzbDGNTHZsm+7e344NnAynnGIQg==
From: Benjamin Koerner <bk@simonwunderlich.de>
Date: Thu, 17 Dec 2026 15:50:21 +0100
Subject: [PATCH mt76-next v3 1/2] wifi: make ath spectrum capture format
 reusable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-spectrum-scan-v3-1-b34bea961cd2@simonwunderlich.de>
References: <20261217-spectrum-scan-v3-0-b34bea961cd2@simonwunderlich.de>
In-Reply-To: <20261217-spectrum-scan-v3-0-b34bea961cd2@simonwunderlich.de>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Jeff Johnson <jjohnson@kernel.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>, 
 Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 ath10k@lists.infradead.org, ath11k@lists.infradead.org, 
 sw@simonwunderlich.de, se@simonwunderlich.de, 
 Benjamin Koerner <bk@simonwunderlich.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797519058; l=9320;
 i=bk@simonwunderlich.de; s=20261103; h=from:subject:message-id;
 bh=XKRC894t+IYnneK9hqphJgLwmZ8phxFnppg7TE6AjDc=;
 b=uXSHYtCIKSE2HqTMn8JsiHWlZLD1rja1d707n642z1ciDlTLueoubqYKY6dnYpUqq2qk/yHRZ
 Xv7w8EgooDrCtgz2vfTM7NnVlN1EsIyXj5fhQujsaei8/CYDum6RuHA
X-Developer-Key: i=bk@simonwunderlich.de; a=ed25519;
 pk=Dd/DPZ82OeVumY2cEyhZKmp8gPSUlDQq4ZNsviCZcss=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_065120_247836_2198572A 
X-CRM114-Status: GOOD (  19.70  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

To be able to reuse the TLV-based spectrum capture format used for the
spectral scan feature of ath wifi driver family, move definitions to a
common header file and replace ath-specific naming.

Generated with following coccinelle semantic patch:

	@@
	@@
	- struct fft_sample_tlv
	+ struct spectrum_capture_tlv
	@@
	@@
	- enum ath_fft_sample_type
	+ enum spectrum_capture_type

Moving the enum and struct definitions into their own header file was
added on top manually.

No functional changes.

Signed-off-by: Benjamin Koerner <bk@simonwunderlich.de>
---
 MAINTAINERS                                      |  2 ++
 drivers/net/wireless/ath/ath10k/spectral.c       |  4 +--
 drivers/net/wireless/ath/ath11k/spectral.c       |  4 +--
 drivers/net/wireless/ath/ath9k/common-spectral.c | 14 +++++------
 drivers/net/wireless/ath/ath9k/debug.h           |  2 +-
 drivers/net/wireless/ath/spectral_common.h       | 31 +++++-------------------
 include/net/spectrum.h                           | 30 +++++++++++++++++++++++
 7 files changed, 50 insertions(+), 37 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 70be821a1bb3..ceb760f54386 100644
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
@@ -19608,6 +19609,7 @@ X:	include/net/ieee80211_radiotap.h
 X:	include/net/iw_handler.h
 X:	include/net/mac80211.h
 X:	include/net/netfilter/
+X:	include/net/spectrum.h
 X:	include/net/wext.h
 X:	include/uapi/linux/netfilter*
 X:	include/uapi/linux/netfilter/
diff --git a/drivers/net/wireless/ath/ath10k/spectral.c b/drivers/net/wireless/ath/ath10k/spectral.c
index 2240994390ed..5616c9c3d149 100644
--- a/drivers/net/wireless/ath/ath10k/spectral.c
+++ b/drivers/net/wireless/ath/ath10k/spectral.c
@@ -9,7 +9,7 @@
 #include "wmi-ops.h"
 
 static void send_fft_sample(struct ath10k *ar,
-			    const struct fft_sample_tlv *fft_sample_tlv)
+			    const struct spectrum_capture_tlv *fft_sample_tlv)
 {
 	int length;
 
@@ -82,7 +82,7 @@ int ath10k_spectral_process_fft(struct ath10k *ar,
 	reg0 = __le32_to_cpu(fftr->reg0);
 	reg1 = __le32_to_cpu(fftr->reg1);
 
-	length = sizeof(*fft_sample) - sizeof(struct fft_sample_tlv) + bin_len;
+	length = sizeof(*fft_sample) - sizeof(struct spectrum_capture_tlv) + bin_len;
 	fft_sample->tlv.type = ATH_FFT_SAMPLE_ATH10K;
 	fft_sample->tlv.length = __cpu_to_be16(length);
 
diff --git a/drivers/net/wireless/ath/ath11k/spectral.c b/drivers/net/wireless/ath/ath11k/spectral.c
index 03af39071839..b69a85ee0b36 100644
--- a/drivers/net/wireless/ath/ath11k/spectral.c
+++ b/drivers/net/wireless/ath/ath11k/spectral.c
@@ -646,7 +646,7 @@ int ath11k_spectral_process_fft(struct ath11k *ar,
 		return -EINVAL;
 	}
 
-	length = sizeof(*fft_sample) - sizeof(struct fft_sample_tlv) + num_bins;
+	length = sizeof(*fft_sample) - sizeof(struct spectrum_capture_tlv) + num_bins;
 	fft_sample->tlv.type = ATH_FFT_SAMPLE_ATH11K;
 	fft_sample->tlv.length = __cpu_to_be16(length);
 
@@ -686,7 +686,7 @@ int ath11k_spectral_process_fft(struct ath11k *ar,
 
 	if (ar->spectral.rfs_scan)
 		relay_write(ar->spectral.rfs_scan, fft_sample,
-			    length + sizeof(struct fft_sample_tlv));
+			    length + sizeof(struct spectrum_capture_tlv));
 
 	return 0;
 }
diff --git a/drivers/net/wireless/ath/ath9k/common-spectral.c b/drivers/net/wireless/ath/ath9k/common-spectral.c
index 5c8a6a120cb0..8d273f3cb651 100644
--- a/drivers/net/wireless/ath/ath9k/common-spectral.c
+++ b/drivers/net/wireless/ath/ath9k/common-spectral.c
@@ -27,7 +27,7 @@ static s8 fix_rssi_inv_only(u8 rssi_val)
 }
 
 static void ath_debug_send_fft_sample(struct ath_spec_scan_priv *spec_priv,
-				      struct fft_sample_tlv *fft_sample_tlv)
+				      struct spectrum_capture_tlv *fft_sample_tlv)
 {
 	int length;
 	if (!spec_priv->rfs_chan_spec_scan)
@@ -138,14 +138,14 @@ ath_cmn_process_ht20_fft(struct ath_rx_status *rs,
 	struct ath_common *common = ath9k_hw_common(spec_priv->ah);
 	struct ath_hw *ah = spec_priv->ah;
 	struct ath_ht20_mag_info *mag_info;
-	struct fft_sample_tlv *tlv;
+	struct spectrum_capture_tlv *tlv;
 	int i = 0;
 	int ret = 0;
 	int dc_pos = SPECTRAL_HT20_NUM_BINS / 2;
 	u16 magnitude, tmp_mag, length;
 	u8 max_index, bitmap_w, max_exp;
 
-	length = sizeof(fft_sample_20) - sizeof(struct fft_sample_tlv);
+	length = sizeof(fft_sample_20) - sizeof(struct spectrum_capture_tlv);
 	fft_sample_20.tlv.type = ATH_FFT_SAMPLE_HT20;
 	fft_sample_20.tlv.length = __cpu_to_be16(length);
 	fft_sample_20.freq = __cpu_to_be16(freq);
@@ -225,7 +225,7 @@ ath_cmn_process_ht20_fft(struct ath_rx_status *rs,
 	if (ret < 0)
 		return ret;
 
-	tlv = (struct fft_sample_tlv *)&fft_sample_20;
+	tlv = (struct spectrum_capture_tlv *)&fft_sample_20;
 
 	ath_debug_send_fft_sample(spec_priv, tlv);
 
@@ -243,7 +243,7 @@ ath_cmn_process_ht20_40_fft(struct ath_rx_status *rs,
 	struct ath_hw *ah = spec_priv->ah;
 	struct ath9k_hw_cal_data *caldata = ah->caldata;
 	struct ath_ht20_40_mag_info *mag_info;
-	struct fft_sample_tlv *tlv;
+	struct spectrum_capture_tlv *tlv;
 	int dc_pos = SPECTRAL_HT20_40_NUM_BINS / 2;
 	int i = 0;
 	int ret = 0;
@@ -259,7 +259,7 @@ ath_cmn_process_ht20_40_fft(struct ath_rx_status *rs,
 	else
 		ext_nf = ATH_DEFAULT_NOISE_FLOOR;
 
-	length = sizeof(fft_sample_40) - sizeof(struct fft_sample_tlv);
+	length = sizeof(fft_sample_40) - sizeof(struct spectrum_capture_tlv);
 	fft_sample_40.tlv.type = ATH_FFT_SAMPLE_HT20_40;
 	fft_sample_40.tlv.length = __cpu_to_be16(length);
 	fft_sample_40.freq = __cpu_to_be16(freq);
@@ -402,7 +402,7 @@ ath_cmn_process_ht20_40_fft(struct ath_rx_status *rs,
 	if (ret < 0)
 		return ret;
 
-	tlv = (struct fft_sample_tlv *)&fft_sample_40;
+	tlv = (struct spectrum_capture_tlv *)&fft_sample_40;
 
 	ath_debug_send_fft_sample(spec_priv, tlv);
 
diff --git a/drivers/net/wireless/ath/ath9k/debug.h b/drivers/net/wireless/ath/ath9k/debug.h
index 804e2a0a0c20..b7f051a42a6b 100644
--- a/drivers/net/wireless/ath/ath9k/debug.h
+++ b/drivers/net/wireless/ath/ath9k/debug.h
@@ -22,7 +22,7 @@
 
 struct ath_txq;
 struct ath_buf;
-struct fft_sample_tlv;
+struct spectrum_capture_tlv;
 
 #ifdef CONFIG_ATH9K_DEBUGFS
 #define TX_STAT_INC(sc, q, c)	 do { (sc)->debug.stats.txstats[q].c++; } while (0)
diff --git a/drivers/net/wireless/ath/spectral_common.h b/drivers/net/wireless/ath/spectral_common.h
index fe187c1fbeb0..80eb958a851a 100644
--- a/drivers/net/wireless/ath/spectral_common.h
+++ b/drivers/net/wireless/ath/spectral_common.h
@@ -17,6 +17,8 @@
 #ifndef SPECTRAL_COMMON_H
 #define SPECTRAL_COMMON_H
 
+#include <net/spectrum.h>
+
 #define SPECTRAL_HT20_NUM_BINS		56
 #define SPECTRAL_HT20_40_NUM_BINS		128
 
@@ -25,29 +27,8 @@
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
-	struct fft_sample_tlv tlv;
+	struct spectrum_capture_tlv tlv;
 
 	u8 max_exp;
 
@@ -65,7 +46,7 @@ struct fft_sample_ht20 {
 } __packed;
 
 struct fft_sample_ht20_40 {
-	struct fft_sample_tlv tlv;
+	struct spectrum_capture_tlv tlv;
 
 	u8 channel_type;
 	__be16 freq;
@@ -93,7 +74,7 @@ struct fft_sample_ht20_40 {
 } __packed;
 
 struct fft_sample_ath10k {
-	struct fft_sample_tlv tlv;
+	struct spectrum_capture_tlv tlv;
 	u8 chan_width_mhz;
 	__be16 freq1;
 	__be16 freq2;
@@ -112,7 +93,7 @@ struct fft_sample_ath10k {
 } __packed;
 
 struct fft_sample_ath11k {
-	struct fft_sample_tlv tlv;
+	struct spectrum_capture_tlv tlv;
 	u8 chan_width_mhz;
 	s8 max_index;
 	u8 max_exp;
diff --git a/include/net/spectrum.h b/include/net/spectrum.h
new file mode 100644
index 000000000000..5072d091ae2a
--- /dev/null
+++ b/include/net/spectrum.h
@@ -0,0 +1,30 @@
+/* SPDX-License-Identifier: ISC */
+
+#ifndef _NET_SPECTRUM
+#define _NET_SPECTRUM
+
+#include <linux/compiler_attributes.h>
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
+
+#endif /* _NET_SPECTRUM */

-- 
2.47.3


