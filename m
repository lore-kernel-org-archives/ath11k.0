Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B55D606A333
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 20:11:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JYc2LynH;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=k5o/Pqnm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=DvNDXsxT4IqmTRP0jZ3RDeILaVyunsfF/hv4cjD5qF0=; b=JYc2LynHBnZ3AGIM60iHvdKLmI
	i9IkC7BMoSxvdvy2+tZmG0pZ70hQSSD426LsBsJLXtdAmvQ0kJlo8nt1i9o1+/xpH6UNkLS0/5pG+
	qs1pKlHh1wKkhJ1dcgnyZ1ZqxmqB2nnNfrdKOCGR0gWhcGMGpXwwbaff9c6EXpDVxK/2T/7ylv1RN
	RrolICa/ZKEEW1xH4mEJ4VRe9iJpvlsgMwsg46ueW2TsEXDGRmMnzexpKkdK4CJeXCnQouInTZZFn
	IiUmIreg/dN5PKqb/VfrcdM9FFjwuli4ClWmSLaO/qE+EZaHaMBbaI0YXzw32iztJDb11W9ymITdf
	xunC7f6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6CW-0000000BSCb-3VWB;
	Tue, 22 Dec 2026 20:11:12 +0000
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6CU-0000000BSCB-1wWr
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 20:11:11 +0000
Received: by mail-ed1-x52a.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcc8so1570026a12.2
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 12:11:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797970269; x=1798575069; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DvNDXsxT4IqmTRP0jZ3RDeILaVyunsfF/hv4cjD5qF0=;
        b=k5o/Pqnm135rSH4+w+ZCvaMHeMoKuFX42fy9MeQf6ZRKE4ART4l8Fj8d4m0HRFuh6L
         LH+bHbEwaIh/9cm+R7lvqjKXztuq81qcZ6x3DOs8dE0D9YKkVWYwkX/XMF1JH90jZfkc
         dvDgz5hjJ4c1BMHQ2mI6MRjNTYMo+uouH3/YCDvad7830lg2M6/FFTTQjly+68t8Hal6
         F38ncEHnMBQ7r04ifB1W141v6d5gChivkmphSuEGd2spzps5T8urW2AKi9iBKeVSGHJ2
         Yv6mBf3p5wRlqwIOQpU4WS88Uh7dV0aCmuic3GQ0yczJJ3yhGseJD7KeYquY0+9JIphp
         LUFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970269; x=1798575069;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DvNDXsxT4IqmTRP0jZ3RDeILaVyunsfF/hv4cjD5qF0=;
        b=W5IxzZQtPlRsCMTY+uNpWzoo+0TRmvQ7FLgA8CjQYI2lwom/YqPjRhAoqgh59NK2tI
         1ZZmNhg7grKmKq41iyq9kiU1/s4zXby3TVxmX48/SCBlnsFMhnB3ztqSIv3/6YAw6sbn
         2qz84e6R9T37CmQ7Y/YXHtnXtZjtAJ8K/szQqc75BXNvnwg0TbVuRuvAjv/jxSU3a5LA
         4fH4h7ZKIcwyeRc+s/9uoRyBa0CdKWTh+OScZUjGDqS1pewrD3+f7iIrMSWFFw6enbyd
         r2h14YAwzqE3mX3ChRts9HRndoULvabxDFs/fM40ji3QOXxXn2TlxX26pH4OqA8TFe6g
         NZkw==
X-Forwarded-Encrypted: i=1; AL+hErE07KgHNvnP0N73OkSzM3u8lRLPSobFfwXvkTWEPjKPR/IVyVErH3xnv4QTWO6g+9rFpbruY9w=@lists.infradead.org
X-Gm-Message-State: AB4q+uFYVLG5He1reOicWV9L8kPr9f8LnFCRGfWKlLAyjAxaCM9cnpWa
	3pkDn9mlN4gfBO9gWDgJI8FW1Wg6i13M5ew6oDNmXkdSOcefT12ekL6lLeSJwv+8Dw==
X-Gm-Gg: AZFdTZckW5O2LX0shbnVYrXEEPX6oecNZ6Dl3ZdT5ogaULt4DACYEulookRuCeBT+Ef
	TGvThPCp47zzEOMj7CoCwwWxvjd6kf0WIWFZcz4IV7fmuqM6NmYckc1ZqeSwJIJ3jmwlUR8VO2S
	HT7N5cPfqW1MZPlUatGecAdPB99d7/AaCNhWX9M4ZF3yQYFMgqMY7LRx/VhW9XFJ2CsU1k/AK3X
	Gvk1VEkFFfAiVXFWlD3wAP/NdQ5vNnQqCK8Qo+2twC7OPeL9u3wDubBdXSsrPtGWohU9z0FXLBx
	g0zrOSjOt8UnHmk3yosQlQuaBJHJSF0jWb0E8nZ3rv5pyQ0dF51ZX2KMePCT+YErSXDoKM7Yzx4
	UNsi42fGzc8BU8Q2snLaXNBejhrCRiQpj51aIIoSMo+fcqBa46O0w4Ys0YeJKjoFfYFgESjIgvK
	ctGD6ZyJmdyw5Vo24hciNAjpluymeD4pPi0PPusTXioWtssk2wmsAdDIEHkcULJ3DwlhI89G8nv
	4PgwIZCDPpsacbPX/v0hrI2Tp22FLGg1GgzcE/LdWLA+xZntEMwZa9WYmYaUxZ1YhFRb/1uyk0T
	wEZSMOGF3ve3ZmJAf+VUmsZbp9ZUUQ/ieusf2/zS1xBZYWZz0TOegmOM3SkLPHVfiI46fN0cW/g
	rKupgYJ++1Roz+1gvycda4aRPHR7l9F8LnjxfykWRNmykRv7t7fQy3tlTgFDR+UzyamK9Ka+NgJ
	QguasGPYmv4e8Q2YviLgCFfRzI8ZL795CFnBqFigYDj2hxnblBxQgYflfqXWioy3pgff8zsHo6m
	DDSpt/CgUOvWln3wuJQE9MioNacfRWiB9yFlDk7pyCXe+K6RXG/oSaKR+cT6f0nrGFqem+nMt4v
	+L9mYHbNh0ihkNhhVqfA2yg8QpTHJaE=
X-Received: by 2002:a17:907:9485:b0:c50:576f:b3a8 with SMTP id a640c23a62f3a-c59ea948d30mr239643266b.48.1797970268596;
        Tue, 22 Dec 2026 12:11:08 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de39sm277323966b.73.2026.12.22.12.11.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:11:08 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Tamizh Raja <tamizh.raja@oss.qualcomm.com>,
	Nicolas Escande <nico.escande@gmail.com>,
	Christopher Griffin <christophergriffin05@gmail.com>,
	John Crispin <john@phrozen.org>,
	Kalle Valo <kvalo@kernel.org>
Subject: [PATCH ath-next v2] wifi: ath11k: report TX retries in station statistics
Date: Tue, 22 Dec 2026 21:11:06 +0100
Message-ID: <20261222201106.1923711-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_121110_530367_815DA2E6 
X-CRM114-Status: GOOD (  10.35  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k does not fill NL80211_STA_INFO_TX_RETRIES, and mac80211's TX
status accounting leaves it at zero because the driver reports no
per-rate try counts. The HTT PPDU statistics carry the MPDUs tried and
acknowledged per user. Report the unacknowledged MPDUs per station as TX
retries and leave TX failures to mac80211. Over 6 runs of 30 s the
station's TX retries track the firmware's pdev mpdu_requeued counter to
within 57 MPDUs.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Tamizh Raja replied "Change LGTM" to v1.

v2:
- rebased onto ath-next 6c17058df513; since commit 3b39391ba07d ("wifi:
  ath11k: read a station's TX rate and durations under base_lock")
  sta_statistics reads the TX statistics under base_lock, so the counter
  is now read there too; dp_rx.c updates it under the same lock
- dropped the Assisted-by trailer

Built with W=1 for x86_64 and arm64.

I used Claude (Anthropic) to help write these patches.

v1: https://lore.kernel.org/all/20261018171803.1545946-1-julius@bairaktaris.de/

 drivers/net/wireless/ath/ath11k/core.h  | 1 +
 drivers/net/wireless/ath/ath11k/dp_rx.c | 5 +++++
 drivers/net/wireless/ath/ath11k/mac.c   | 2 ++
 3 files changed, 8 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a0d725923ef24..f7ba888b617af 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -556,6 +556,7 @@ struct ath11k_sta {
 	struct rate_info last_txrate;
 	u64 rx_duration;
 	u64 tx_duration;
+	u32 tx_retries;
 	u8 rssi_comb;
 	struct ewma_avg_rssi avg_rssi;
 	s8 rssi_beacon;
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6d95f7b343a55..726a9fc807a0c 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1454,6 +1454,11 @@ ath11k_update_per_peer_tx_stats(struct ath11k *ar,
 	sta = peer->sta;
 	arsta = ath11k_sta_to_arsta(sta);
 
+	if (usr_stats->cmpltn_cmn.mpdu_tried >
+	    usr_stats->cmpltn_cmn.mpdu_success)
+		arsta->tx_retries += usr_stats->cmpltn_cmn.mpdu_tried -
+				     usr_stats->cmpltn_cmn.mpdu_success;
+
 	memset(&arsta->txrate, 0, sizeof(arsta->txrate));
 
 	switch (flags) {
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..f9559c9045efd 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -9438,11 +9438,13 @@ static void ath11k_mac_op_sta_statistics(struct ieee80211_hw *hw,
 	spin_lock_bh(&ar->ab->base_lock);
 	sinfo->rx_duration = arsta->rx_duration;
 	sinfo->tx_duration = arsta->tx_duration;
+	sinfo->tx_retries = arsta->tx_retries;
 	txrate = arsta->txrate;
 	spin_unlock_bh(&ar->ab->base_lock);
 
 	sinfo->filled |= BIT_ULL(NL80211_STA_INFO_RX_DURATION);
 	sinfo->filled |= BIT_ULL(NL80211_STA_INFO_TX_DURATION);
+	sinfo->filled |= BIT_ULL(NL80211_STA_INFO_TX_RETRIES);
 
 	if (txrate.legacy || txrate.nss) {
 		if (txrate.legacy) {

base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0


