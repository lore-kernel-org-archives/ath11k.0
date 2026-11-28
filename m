Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1CD460A2623
	for <ath11k@archiver.kernel.org>; Sat, 28 Nov 2026 23:40:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ot3+gjsx;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=gaqtqDIV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0uz6Hf36q8V5AK6BSJTuwcIkl4YmEPLjfh0fpS0BB8U=; b=ot3+gjsxPIR+2y
	EM4+pR/aWunNA8nnWJPSVDQFx6Y/pGPCbBsmhxwoPQ0ydbu+HheX8mNiTESGgH5RnTy0DbjinKWD+
	WNQICOtAFs0G4a2EdZ6TF7XevTm5+ajzoqyCwKXWy+Hs+CPHFvkRg89bgrdNgFmiXUdffXGHe2K4v
	X6ysGAh11Wi41CZOGtpff+/htvs+8PHqmXDjnQOnOLh1Cem749OLzqZ82LuzMbDHA0bILNp59OnK7
	UO1tjIbXT5Tp1yOjb4MEzPAQn34jRLDTcavBV9mi1e1IA+T0lHU/EoKQRE9E/1ZLTWuYFlIwp5m/w
	EzOeMntwBSrPHwGh1Ddg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXS2A-00000001KAI-20AL;
	Sat, 28 Nov 2026 23:40:46 +0000
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXS27-00000001K7x-32Ma
	for ath11k@lists.infradead.org;
	Sat, 28 Nov 2026 23:40:45 +0000
Received: by mail-ed1-x536.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so10519542a12.0
        for <ath11k@lists.infradead.org>; Sat, 28 Nov 2026 15:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795909242; x=1796514042; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0uz6Hf36q8V5AK6BSJTuwcIkl4YmEPLjfh0fpS0BB8U=;
        b=gaqtqDIViH8sCAl+cfIDtAvvoAXb8ZzaEBKsSq19lnUjrefLwVKvbHtl0Hfe23ozt+
         l1slm9Bhq5YwzveDJ1rgu9tpO0zr2XShNlpGMBk3w2fgHDd7GYMF9IbGftb0bqV33g6T
         QN2qcPktkCDiohsSzDdwpHwoa4+/xq0EBLoIwezj1gDwXJn/ni4TEbYutv5KR50RxZ7e
         C5SZPinOeHuLbhgQ2MpzA27yb3yBYZ90UJrW17CwahkQvfD84zeB4tw9b+QTQeEm6Z7X
         sROh5O4HuSqfyaTA83FYOqNg8Y96ZUejQujODpEv6pVXLfg009eHWtVqSzyjDlBECYuo
         BuCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795909242; x=1796514042;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0uz6Hf36q8V5AK6BSJTuwcIkl4YmEPLjfh0fpS0BB8U=;
        b=kBm3/e+mA0ng//BrIfXZ1IRGnfM42F+Ja52HMAtYLeo7lu11MuDHT8wD+fGipl5ntP
         OUbAfMdkIfmSQCHD8G00qirwxNuTC4zQshv9g+n34CZQHs9i7lMCaWpCt7PBfgOVWj7t
         ynGilFhBB0O8aspnsnuJ+CcS9nxMyZEBgkP5uvv/Y3JfiLPJ7AC5YS+Tv9MjgE4wUAfm
         00YNz/S3OJiQGd0MbpYnPAocdvvVuYJ+yp9tXVArMI0P2U/gk1kEh63EErpi12WfubMl
         YyMYHWLR0n8xUtrZelJzua+a+wZityqGg0fBRYJF6q75d37Kok5MeF43EgStiXnic+YQ
         01Tw==
X-Forwarded-Encrypted: i=1; AL+hErG4RU6BZaFW3AmGwF2qdMbxn7JyHsccAaFrSxhkMKYtShEFjYjVpR6iEpychGjtxdHoW6kUugE=@lists.infradead.org
X-Gm-Message-State: APuU4Z8VgrWa0nkrtjTqHhaXVry16MQJ3WaDyn4+G47zI84dc7muw7yp
	o61OnC8fAU+H4zWS+c0Bq/AGeY0DHq/OJdR5Z+TqG33PkrCrVebk29o1zw9YiRESjw==
X-Gm-Gg: AZFdTZdCWUYxZI6lpCDvjp30NKrAoB+azJDIbSkJkn5IgzUaV4UOR9KI6nHeQY4HQQa
	SCCJ+HkpQA3hOOa+54QXbExDo04f7YRpfCAbIB3IHI60yNglJ9lxT+cnakEXgV8fM25UC6mn5CI
	dl8w/z4nYksQUFYIQ1C2HMlVd1pYWBfNfKTzq3CUGWP0OHA+mKpmS/707iU+ZCuIXylRhSLGJxl
	466iWBLex8aX9MMmZ1hy8ZrbTvLfMYjIE4015Uq41MXbL07cnehqkpJDDJXzTlYKbJZU4NFapD/
	md8OQryc4B/4NmkoxMDWJe2+wr6sW1dK29vPhxxf68EsI28Fo0u1VMciN32KGl7wGyoZIcnCd75
	ArDFKxNXSF1nncDSNZUTFdEBMUHQ2boDYLqq4Rgzv26BNkc0MViI9Gejw2gNSBZJoTO9Q+DE9Md
	kClMydcCeEsTVlFPWf14Bak3JJXUrCmkjJsfJC8z2cHbHO6QeP0D870APuWuvNS1fc28dD9OiUS
	UjOpk0rAAIErfClnmUhZ0nCS6mW6AALCiQnAo2mw073gmcoXTRht2ZU3WvEZzJyAG4WOgPZozZH
	Pck5HQ65p8pfDh6FR66WA2la+Pdtll57L+GpUPDDmE5y3b6d9zrlpPzlvN5BLASToH/zS7rPFgl
	RZU0WMrEU31Iq/bn6uVEgk1Da0NnHLkLAyYo2RU/Mp9wzl5J+yfuPZcPR4Cbi8kfvMZ0OL4StMr
	AMLwCMkMDeUnL12L/kes84cDbDJ5+iP+fHhuh6vQDo5EBFu6ZvFScdxHgd0Lcd+5TOrMnmS0fOp
	dYHrQnlgqzao2JZA4Feq31erHXhjVF8LgtOtqsQ/At8L4CUEgJPD1E11+S17DS6m1tmt3/ru0dY
	eMvs25+PEEfgZQ==
X-Received: by 2002:a17:907:3e28:b0:c41:7e99:c6c2 with SMTP id a640c23a62f3a-c513ac99405mr2485050466b.44.1795909241845;
        Sat, 28 Nov 2026 15:40:41 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afec08asm1011946966b.73.2026.11.28.15.40.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:40:41 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Felix Fietkau <nbd@nbd.name>,
	tamizh.raja@oss.qualcomm.com,
	jtornosm@redhat.com,
	baochen.qiang@oss.qualcomm.com,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	sriram.ramachandran@oss.qualcomm.com,
	yaojiale02@163.com,
	quic_pradeepc@quicinc.com,
	quic_msinada@quicinc.com,
	quic_vnaralas@quicinc.com,
	slakkavalli@datto.com,
	kvalo@kernel.org,
	sven@narfation.org,
	john@phrozen.org,
	toke@toke.dk,
	Christopher Griffin <christophergriffin05@gmail.com>
Subject: [PATCH ath-next v7 03/10] wifi: ath11k: enable airtime queue limits
Date: Sun, 29 Nov 2026 00:40:32 +0100
Message-ID: <20261128234039.2255455-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128234039.2255455-1-julius@bairaktaris.de>
References: <20261128234039.2255455-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_154043_790744_F6F92E95 
X-CRM114-Status: GOOD (  10.77  )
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

Without NL80211_EXT_FEATURE_AQL, mac80211 applies no airtime queue limit,
and a saturated download moves every queued frame into the hardware TX
rings. Set the bit. mac80211 estimates each frame's airtime from the
rate ath11k reports through ieee80211_tx_status_ext(), and charges its
4 us floor while that rate is unset. Only the PPDU stats set it, so
single pdev chips, which take the rate from the tx completion instead,
would stay at the floor; set it there as well.

With the series and the AP pinned to VHT MCS 0, a TCP download to one
1x1 VHT80 station keeps 22 Mbit/s while the sender's mean RTT falls from
526-587 ms to 42-44 ms (three interleaved runs per arm, default limits).

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v7: no change
v6: report the tx completion rate on single pdev chips, which stayed at
the 4 us airtime floor

 drivers/net/wireless/ath/ath11k/dp_tx.c | 6 ++++++
 drivers/net/wireless/ath/ath11k/mac.c   | 1 +
 2 files changed, 7 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 25a91681a2192..d4c98a2459ff0 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -650,6 +650,12 @@ void ath11k_dp_tx_update_txcompl(struct ath11k *ar, struct hal_tx_status *ts)
 			ath11k_mac_he_ru_tones_to_nl80211_he_ru_alloc(ru_tones);
 	}
 
+	/* Single pdev chips have no other source for the rate reported to
+	 * mac80211, which estimates airtime from it.
+	 */
+	if (ab->hw_params.single_pdev_only)
+		arsta->last_txrate = arsta->txrate;
+
 	if (ath11k_debugfs_is_extd_tx_stats_enabled(ar))
 		ath11k_debugfs_sta_add_tx_stats(arsta, peer_stats, rate_idx);
 
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index ec92c825f809c..bf39005fb0ae4 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -10655,6 +10655,7 @@ static int __ath11k_mac_register(struct ath11k *ar)
 	ar->hw->sta_data_size = sizeof(struct ath11k_sta);
 
 	wiphy_ext_feature_set(ar->hw->wiphy, NL80211_EXT_FEATURE_CQM_RSSI_LIST);
+	wiphy_ext_feature_set(ar->hw->wiphy, NL80211_EXT_FEATURE_AQL);
 	wiphy_ext_feature_set(ar->hw->wiphy, NL80211_EXT_FEATURE_STA_TX_PWR);
 	if (test_bit(WMI_TLV_SERVICE_BSS_COLOR_OFFLOAD,
 		     ar->ab->wmi_ab.svc_map)) {
-- 
2.53.0


