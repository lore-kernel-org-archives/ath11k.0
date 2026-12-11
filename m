Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CC7E606A331
	for <ath11k@archiver.kernel.org>; Fri, 11 Dec 2026 12:49:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z1SV9pnm;
	dkim=pass (2048-bit key) header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=cRass/IQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2Dq2/BAuh1/fUNAOOk5mrZehrmatnjlyV1ZQgaaqhmw=; b=z1SV9pnmgyJoB2
	w4FtVC05Q/KsfZq4+4+k42EGpic8VQTaFpb9mMhC+SpCgCfOrLUxnq51QPVA1Aw8HNSUBey6sWiFL
	4r9xY1xdwhAOxAlNFQDE/D+zMPTTnjjqO5H1jBig97fhr0VdGqNlzpu/aDC/alrqoUkxc8IlCvbYF
	6KAu4PG0CnBO1KU0aTqiTkoJtaPkfjL3AqjjPldV0HFljuHzuZTlqI4LUdJjnT2lQsVm49fWLbh6b
	4NOEBoiZ1VJnDqzaDxR5j6yOiWeNrgVNzm3FE7k5iyF0kY1eviJiZnXcfkcYWKomoQSgwZeEqiAbF
	gkL7+8pWgUWOTX1Z5kxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc044-00000000jEm-2bhh;
	Fri, 11 Dec 2026 12:49:32 +0000
Received: from mail.simonwunderlich.de ([23.88.38.48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc041-00000000jDW-3bCu;
	Fri, 11 Dec 2026 12:49:31 +0000
Received: by mail.simonwunderlich.de (Postfix) id 5C213FA0B2;
	Fri, 11 Dec 2026 13:49:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=simonwunderlich.de;
	s=09092022; t=1796993364;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2Dq2/BAuh1/fUNAOOk5mrZehrmatnjlyV1ZQgaaqhmw=;
	b=cRass/IQ7OgINhFASfFglxl05jpFJG526q7gV5d7G/SxmSiQCwzdPB0ZOiNaEpLYRUcLJ7
	BL4/FNJR8XK7z+96lx9jRaXAbu/SmbaaG6358hSDHJw+5fbc3CcT9rc8PBiorYUrAHGJ27
	S7suE5JZpM29JjIpt8oPlt30itHi5oPPIYcQIbT4AsC6St9Jo8IN3Sx2BCWD0fTTDx5r3k
	XwWDjl/VUCSye8+bupOJuWeRejWVabWKAIGjD9/G35X3z9YyvnDU0Ww1816noGHZUGwuwU
	CttSVXLpBJk9I+70BWNPF5zkJoDRvdTD5zzwznYCKbBQXdThfdrP7TKmBjb9Rg==
From: Benjamin Koerner <bk@simonwunderlich.de>
Date: Fri, 11 Dec 2026 13:49:04 +0100
Subject: [PATCH RFC mt76-next v2 1/2] wifi: make ath spectrum capture
 format reusable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-spectrum-scan-v2-1-7026ec84466e@simonwunderlich.de>
References: <20261211-spectrum-scan-v2-0-7026ec84466e@simonwunderlich.de>
In-Reply-To: <20261211-spectrum-scan-v2-0-7026ec84466e@simonwunderlich.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796993345; l=8833;
 i=bk@simonwunderlich.de; s=20261103; h=from:subject:message-id;
 bh=hBNdLWOtfqe7WmCPsytt3GO+Kic3msbOPVFu2TYgIAk=;
 b=SJdhVfXMUgjVFVdFWVmSNnkkqDkl12j1GUjb6LSyMRHMo4nViGTJz6b7ofGp2WWy8o5LMRMsj
 JhRnC0bjkhhBRGa0r4/vrlVgPmfbm8JUwPRCduZ5tnCrMFwBA0bO3CB
X-Developer-Key: i=bk@simonwunderlich.de; a=ed25519;
 pk=Dd/DPZ82OeVumY2cEyhZKmp8gPSUlDQq4ZNsviCZcss=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_044930_217290_610E5991 
X-CRM114-Status: GOOD (  19.82  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

To be able to reuse the TLV-based spectrum capture format used for the
spectral scan feature of ath wifi driver family, move definitions to a
common header file and replace ath-specific naming.

Signed-off-by: Benjamin Koerner <bk@simonwunderlich.de>
---
 MAINTAINERS                                      |  2 ++
 drivers/net/wireless/ath/ath10k/spectral.c       |  4 +--
 drivers/net/wireless/ath/ath11k/spectral.c       |  4 +--
 drivers/net/wireless/ath/ath9k/common-spectral.c | 14 +++++------
 drivers/net/wireless/ath/ath9k/debug.h           |  2 +-
 drivers/net/wireless/ath/spectral_common.h       | 31 +++++-------------------
 include/net/spectrum.h                           | 24 ++++++++++++++++++
 7 files changed, 44 insertions(+), 37 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 4d56a30eb0e7..65e7307dff4a 100644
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
index fe187c1fbeb0..6b66ecf746df 100644
--- a/drivers/net/wireless/ath/spectral_common.h
+++ b/drivers/net/wireless/ath/spectral_common.h
@@ -14,6 +14,8 @@
  * OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.
  */
 
+#include <net/spectrum.h>
+
 #ifndef SPECTRAL_COMMON_H
 #define SPECTRAL_COMMON_H
 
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
index 000000000000..0ef47d9aa119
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

-- 
2.47.3


