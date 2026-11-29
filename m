Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19030606A693
	for <ath11k@archiver.kernel.org>; Sun, 29 Nov 2026 14:42:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Kyt+8lep;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=XoiD9FRQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EeBfHLm6+XB0U6YAgPYjdpRv74gX3P7C4iCv4xrTO/0=; b=Kyt+8lepIqmhl6
	3gl+f2JczjLvM3Lwn/dcoNuYM7D78o22IipbhChHKLP5gqfea67owWlkeWeh/RNw4SzXMPWN+NLCY
	Lxd1Ta3ebklEjyQZW9sMjEL4A3qRvfnQuJTj4LV4V89weqRBO4N2P8+/kFf3GxtDM7JdRT/V7CN1h
	icuhzSPVoEznTNcD4PMadyybyHSiSLY0BvqcchSRGZ7jD8tUKZars5mmZ/5IokiIojevDrskomjcA
	jjPDyfkf3y1j+HHMfs+X+2PMWr4zEkAlZII+mBD+axUxSG7/QZoXCqFP1sY9vD391DTXQJT8HVMLE
	8vya2AoJ6fvLse+tb7nQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXg6p-0000000290r-2Lv4;
	Sun, 29 Nov 2026 14:42:31 +0000
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXg6l-000000028yc-3c1b
	for ath11k@lists.infradead.org;
	Sun, 29 Nov 2026 14:42:29 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c50e26763a4so627693666b.1
        for <ath11k@lists.infradead.org>; Sun, 29 Nov 2026 06:42:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795963346; x=1796568146; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EeBfHLm6+XB0U6YAgPYjdpRv74gX3P7C4iCv4xrTO/0=;
        b=XoiD9FRQYiHr664c+dQ20rkLmj3ERWQLa2qIDJKfGMzw1iMcHLF9l69UfDPbbvxnb3
         1QHB3+P/fegsNbt9k08bZryGDC9jP6jY4nWeE/IMTE0zflKw3prQ1bVd6i+ySuvZvSg/
         OF5gL/NcSfwGClgj2ZhCzuMjAdn9Km5X2pFRhHZlrdKK694yDZt/nIq0SjPX5TVJb15x
         uC9dg+uvztOupjX+2T8k3Ajx2TuTt2ekwOWwXQVq5XUVRS+FB+HmQTWzcXj3ThUPcSU4
         kldtdXqZ2g18PRtQw9T3Rd4QJlLp/AJkfjuxAo6SjMqtfvfQVUrHlsjQ0dTwLMPg2Z/i
         +4pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963346; x=1796568146;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EeBfHLm6+XB0U6YAgPYjdpRv74gX3P7C4iCv4xrTO/0=;
        b=WNfqiTVV+pESjrtn28wnzCCmHdSqZothonWEdT4d7r9aZ2ThdyeIobAsPhuxo1oMbO
         QmIikZeH886ZPFXihm51vQFfE4J6cLNDSMIC8YNbXnbIIYDzYB1RdNLGp04Sbjm60SJN
         a5/IzWzcGXUDRMXM3nNUbeG1Kx0AVlXS3gbkuNAaT8fAEnWgnrykkKS4LCsrfgm6GixZ
         0mauRLPP1WcPLF661VXZNYAgOu87sbaYc0vymtYRLGmnUVe4CJsgQivnEjoz5QBssUp7
         TudfVbB4JdOeDs2TkKu8SkhryXA5VKI++tqNg2loCvbRCOTT3lO8KCaizLGt9yHJSiAJ
         D06Q==
X-Forwarded-Encrypted: i=1; AL+hErF/lflJgTKH8AVBpBu01u3vfWeVL5FLx7+tuXFsvTgNvZm1P1RPxBU54KvjLfdJ5YhoPUQTAho=@lists.infradead.org
X-Gm-Message-State: APuU4Z9/ahu8LOpy6BMrgTMnYWtA+ZiGZtaCFQyoQja0Sg896TVNMfP3
	x/lM/jt1HoGHreB28Zj/ChopS1HiZqd4wIWO6wrfF36Kbj+o3/JGHT7Sg6beT+1UKw==
X-Gm-Gg: AZFdTZe5eHCreo07o80VA+jbk9xzBESISbC4bIuu5Bx4PcvDkH44pCCgL+dgItj1lyE
	ggnmwln3c4p3u+awslc37SMjtGQRc/UK6pLTtU+T/URwdtj7yIv+Pj5T/ue82UkSh4VabdhINf7
	3xdyh/n8yZo4otBoN1SIK+xf6r4QvDonCAtG88uScVQs8wslL4AAFB1F3YG554ICVFYjftOjV7i
	K0GzXMzXncao5Le5+eF+d3NdgGZgAlYmLrrdCbDbkd1DEzK+iJboSyaRqTd5sy1AI2JMJSdviT3
	UlJfP6rbBDTyPPs7UpsjR2bx1RZ6nWXKhkJheVvHXjdWUdKrf5ULj2lTUJqCAUorjRaUBMK/IVs
	9LxKXxwfwQTjCyKa9DBt820SGJ3h15nQo2n4gcYKzus2TeC3aUeded4TZbJ1mNYeHEhIS0N4sy1
	PGq0NmhRbf3a/PeEWZC2N3vma+uqChDH0tI3mESoKqniahFw/e0vB4JRrf8umOGPXK5+jv7upHD
	YnG4d3emt0yNRNr45HKTS13gbvKQ2IAMC0ar4b4EzqBSNmP6BpDKopViKUNFF0sfhvNM/fa1/M4
	tYmzZGvuKfvrh7K15PEL4z3njo7tYRNmrd/O6WtF5ySr+h1EnP35QBOiMXlli32mfg1Fc5KtQtp
	xa/Y7RXMk0F0rPyJytfzaIT0MsF+8EM/Jp5g+mXAyrM1HFpzNCAlirikGjvAN1tVLogiMVndxao
	ts9JkuOwFT792Qhsqm9pqoayIzqClqz5pLYJCzbx4MOhOleG2HkfmqYFeo2QwhmaZvmxaq4DgZG
	cXoE2XrXXCcNdJndzuqBw3Q9Krb4PaefdfGbUSgX3r+riXf/HKhL4+TA1YKjaAoWVMQQ++BFLgp
	XrHVqMXEtCyc
X-Received: by 2002:a17:906:88d:b0:c49:91a9:c7e4 with SMTP id a640c23a62f3a-c513ab0430amr1724848766b.27.1795963346013;
        Sun, 29 Nov 2026 06:42:26 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad01ae8sm1114653966b.9.2026.11.29.06.42.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:42:25 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Felix Fietkau <nbd@nbd.name>,
	Christopher Griffin <christophergriffin05@gmail.com>,
	Jose Ignacio Tornos Martinez <jtornosm@redhat.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
Subject: [PATCH ath-next 2/3] wifi: ath11k: keep a lone low-rate PPDU from the rate given to mac80211
Date: Sun, 29 Nov 2026 15:42:18 +0100
Message-ID: <20261129144219.1443259-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129144219.1443259-1-julius@bairaktaris.de>
References: <20261129144219.1443259-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_064227_933880_3995D3C9 
X-CRM114-Status: GOOD (  15.17  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mac80211 estimates the airtime of each frame it dequeues from the rate
of the station's last TX status, and AQL charges the station that
estimate. ath11k reports the rate of the station's last PPDU, so one
PPDU sent at a basic rate makes every frame dequeued until the next
PPDU statistics cost tens of times its airtime, and AQL holds the
station back for that time. On an IPQ8074 AP, 0.14 % of the data PPDUs
to a station receiving 89 Mbit/s went out at 6 Mbit/s, about 11 a
second.

Keep a running average of the station's PPDU rates, and do not report
a rate more than four times below it unless eight PPDUs in a row have
one, so that a real drop of the rate still reaches mac80211 after eight
PPDUs. The station's statistics still show the rate of each PPDU.


Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.h  |  5 ++++
 drivers/net/wireless/ath/ath11k/dp_rx.c |  2 +-
 drivers/net/wireless/ath/ath11k/dp_tx.c |  2 +-
 drivers/net/wireless/ath/ath11k/mac.c   | 37 +++++++++++++++++++++++++
 drivers/net/wireless/ath/ath11k/mac.h   |  2 ++
 5 files changed, 46 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index d28e0c043f5ed..16bea4c4d9bc9 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -533,6 +533,8 @@ struct ath11k_per_ppdu_tx_stats {
 };
 
 DECLARE_EWMA(avg_rssi, 10, 8)
+/* a bitrate in 100 kbit/s, over about the last 16 PPDUs */
+DECLARE_EWMA(txrate, 4, 16)
 
 struct ath11k_per_peer_cfr_capture {
 	enum ath11k_cfr_capture_method cfr_method;
@@ -555,7 +557,10 @@ struct ath11k_sta {
 	struct work_struct set_4addr_wk;
 	struct rate_info txrate;
 	u32 peer_nss;
+	/* the rate given to mac80211, ath11k_mac_sta_report_txrate() */
 	struct rate_info last_txrate;
+	struct ewma_txrate txrate_avg;
+	u8 txrate_low;
 	u64 rx_duration;
 	u64 tx_duration;
 	u8 rssi_comb;
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 1e4080caaa80d..2c80bd8066fed 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1511,7 +1511,7 @@ ath11k_update_per_peer_tx_stats(struct ath11k *ar,
 	if (tx_duration)
 		ieee80211_sta_register_airtime(sta, airtime_tid, tx_duration, 0);
 
-	memcpy(&arsta->last_txrate, &arsta->txrate, sizeof(struct rate_info));
+	ath11k_mac_sta_report_txrate(arsta);
 
 	/* PPDU stats reported for mgmt packet doesn't have valid tx bytes.
 	 * So skip peer stats update for mgmt packets.
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index fc3e3cb8f8b29..db1ece088bbe4 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -692,7 +692,7 @@ void ath11k_dp_tx_update_txcompl(struct ath11k *ar, struct hal_tx_status *ts)
 	 * mac80211, which estimates airtime from it.
 	 */
 	if (ab->hw_params.single_pdev_only)
-		arsta->last_txrate = arsta->txrate;
+		ath11k_mac_sta_report_txrate(arsta);
 
 	if (ath11k_debugfs_is_extd_tx_stats_enabled(ar))
 		ath11k_debugfs_sta_add_tx_stats(arsta, peer_stats, rate_idx);
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index e82efca9ac8d7..b7b9ebfacf3ec 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6637,6 +6637,43 @@ static void ath11k_mac_wait_reconfigure(struct ath11k_base *ab)
 				    ATH11K_RECONFIGURE_TIMEOUT_HZ);
 }
 
+/* A PPDU rate this many times below the average is an outlier, and this many
+ * outliers in a row are the station's rate.
+ */
+#define ATH11K_TXRATE_OUTLIER_DIV	4
+#define ATH11K_TXRATE_OUTLIER_RUN	8
+
+/**
+ * ath11k_mac_sta_report_txrate() - set the rate given to mac80211
+ * @arsta: the station, with the rate of its last PPDU in txrate
+ *
+ * mac80211 estimates the airtime of each frame it hands to the driver from
+ * the rate of the last TX status, and AQL charges the station that
+ * estimate. A single PPDU sent at a rate far below the station's usual
+ * one, a basic rate for example, would multiply the charge of every frame
+ * dequeued until the next PPDU is reported. Keep such a rate from the
+ * reported one, unless ATH11K_TXRATE_OUTLIER_RUN PPDUs in a row have it.
+ *
+ * Context: holds ab->base_lock.
+ */
+void ath11k_mac_sta_report_txrate(struct ath11k_sta *arsta)
+{
+	unsigned long avg = ewma_txrate_read(&arsta->txrate_avg);
+	u32 rate = cfg80211_calculate_bitrate(&arsta->txrate);
+
+	if (!rate)
+		return;
+
+	ewma_txrate_add(&arsta->txrate_avg, rate);
+
+	if ((unsigned long)rate * ATH11K_TXRATE_OUTLIER_DIV < avg &&
+	    ++arsta->txrate_low < ATH11K_TXRATE_OUTLIER_RUN)
+		return;
+
+	arsta->txrate_low = 0;
+	arsta->last_txrate = arsta->txrate;
+}
+
 static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 {
 	struct ath11k *ar = hw->priv;
diff --git a/drivers/net/wireless/ath/ath11k/mac.h b/drivers/net/wireless/ath/ath11k/mac.h
index b78a357b5472e..4e9fd2efca308 100644
--- a/drivers/net/wireless/ath/ath11k/mac.h
+++ b/drivers/net/wireless/ath/ath11k/mac.h
@@ -13,6 +13,7 @@
 
 struct ath11k;
 struct ath11k_base;
+struct ath11k_sta;
 
 struct ath11k_generic_iter {
 	struct ath11k *ar;
@@ -161,6 +162,7 @@ struct ath11k *ath11k_mac_get_ar_by_vdev_id(struct ath11k_base *ab, u32 vdev_id)
 struct ath11k *ath11k_mac_get_ar_by_pdev_id(struct ath11k_base *ab, u32 pdev_id);
 
 void ath11k_mac_drain_tx(struct ath11k *ar);
+void ath11k_mac_sta_report_txrate(struct ath11k_sta *arsta);
 void ath11k_mac_tx_push_pending(struct ath11k *ar, u8 ac);
 void ath11k_mac_peer_cleanup_all(struct ath11k *ar);
 void ath11k_mac_tx_mgmt_pending_free(struct ath11k *ar);
-- 
2.53.0


