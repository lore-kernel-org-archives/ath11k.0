Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28D58606A322
	for <ath11k@archiver.kernel.org>; Sun,  6 Dec 2026 16:44:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uRQe2I0p;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=C2P3I4wO;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PTcfFXzc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=p2qrEKoNObrrn6x6Z36s0ZzHxdaDNegosVV9wAQ5Mio=; b=uRQe2I0pGBWlq1
	hWIQU970D2PX4k4laAlPDCV6QfNIr1RyavnfsJUKCpsNF8YgFPDQAJBvVFcU1vfLjrTXWk10eAfjM
	3dIQYtRDGUceo3pOYi2oYTEuPf6nDIa7nDsN+SWJPv0B/IncVo2NTrW7mMfaf/QroNCRWqmJvM4p1
	V5Qs9SDNzCT9+pYsPQ3oSZlfg/ht9qz1pTNRpOQzV42WS2yah/OmGkMlpuYlhrgf+CSTU2UH5ap1b
	aKaz5N9rFiwrwL4L+v4f8n7iw2IX8XQDcXEyjfU2pKrAggPTuPJzwwf+qxePPOACXk+Mrbpwf1K2R
	ABNoWsOlGpGehKDqsfvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFM4-00000003mb3-2MTM;
	Sun, 06 Dec 2026 16:44:53 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLu-00000003m7u-1wJF
	for ath11k@bombadil.infradead.org;
	Sun, 06 Dec 2026 16:44:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=p2qrEKoNObrrn6x6Z36s0ZzHxdaDNegosVV9wAQ5Mio=; b=C2P3I4wOuYwbZCk4NrYVCfO0rE
	USMDVPE576RmicgShFRU1E6wJFf4ENGKhZ/eU2tcKzA/JX7/Kp05liPdYbeM4gavL4RRdWMDClgEK
	HIVhRZ98LImrrx/rSdPlpPkFezHYvMO/D3cMrBAxmaGjKgT2qDBys9TEdRh88KzaOS6ashdgV72pU
	8j9wqFxViUqGu6uHxRODhaLPkpWyL2YW6+x5epm9NnS0S9e6vO+C1XbTC8OF0Xh4Q+HhuxKLr43pB
	RvXWKcLQ1/NLpuJ1LvMoQWyN5udboEOq1mQtLo994IQqkSYrA0robdlFAJ5mnciw30jmlyJ8IONJu
	G6efTFXg==;
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLq-00000008xM4-3q0b
	for ath11k@lists.infradead.org;
	Sun, 06 Dec 2026 16:44:41 +0000
Received: by mail-ed1-x531.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so3048153a12.2
        for <ath11k@lists.infradead.org>; Sun, 06 Dec 2026 08:44:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796575475; x=1797180275; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p2qrEKoNObrrn6x6Z36s0ZzHxdaDNegosVV9wAQ5Mio=;
        b=PTcfFXzc1s32MYmd+4YTxfs302oLj0fW94imS4x0eV8zC1AYd88AMcVTuqWiSA0Lrd
         HIt7dlH0q49e6RQvhgnWpWcGsdiD//NWi1EgzN4jOtu9/SLtFQ4RsS1N0WIi6iHUvd0C
         i2SqJ8ajXWH6WNx4d1408s96I2t1WQ0YKbhlYAWUPYMngBaaLBtLNc5/U3XqmY5JSdWS
         ejbQRIv9PJlmQLTqVG55gwiDY3XEEgmTytjbBt9rpkyghDo2J5iyXT+rAobUC0odjXuC
         3vKBxkxszLLpWkAgI2dJbyUm2k8/Ue3muKdhJLswE2g1zugX3VnJ2HT+fxBIKtrTjyzu
         f/Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575475; x=1797180275;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p2qrEKoNObrrn6x6Z36s0ZzHxdaDNegosVV9wAQ5Mio=;
        b=voezBvS5bPcDDglT0zwgmjTe/lVGBTqqKqJliZL/12gK5Rmet/vw9PgXIl1/RnCu3/
         JHmOiBFKQQksMKrHDk+/hNQnRwqwJBs79w8H9msWFcp/qHWXAe7bWoQe2Bxcjg68iXOh
         8kgXsxuGtwdWEjSqgmev3xJZnwu8EYETQbs7FVCY0NFDcE8UcnvY8CNuhF0nxkO3guti
         Aes1syTh5x73pe44w0RObIEXYMb7LsR/fK3Q+FltyNTAuJiTdNl5ykK0mJBpmSnntg/s
         Mw7KrsxrW18cx28MfZ+t/F48KvOynvy6fIgaVDclT3yyd0cJBmZGP+TxWHmjYrgEK2Wz
         GBNw==
X-Forwarded-Encrypted: i=1; AL+hErGYU4KJeZpZ4FaTaQKwx/yF6rlC6FqY+hecMRTIjKZSmrHNvLLkl5uXz5QoRdSV36U/SJMB4hE=@lists.infradead.org
X-Gm-Message-State: AB4q+uEtz0ABjrbeXdfbvcuicYEE1WFwknAup2rKy9YVNczmZPf0zW0V
	7KOJnvHsAUj9ab8IohZ6yMVyLSm80tRT8JV/LBPHCjmKdNfhqMzR9Blr0arx8211eQ==
X-Gm-Gg: AZFdTZeuZe/Kz86cTUYKsRDo15Q1tLxWQHZn6DtlNlZthPmY1rpiyODq1VgkdZNYJFN
	YbgkgZ7Qr3a2pCJQ561Jefl2nqSs+mZ52eejMnp+YcSUkOSnLxzoUbMgqFbUuwHEHoJH4KqXZ4O
	7QPxYadR82J34X+lMFG9KFSU2c3/pfX6nye0CcmjxAC9Y6buEGNP6HisV4Lr7LN8vYat+BwwQ0S
	NJ2pk8OAy/SWGzHCqHeCBHDsluVKW2Unw2FP2J5+fXL5HiH0NNB0dCZQDVa2yq/XmtRZ3XZq1nW
	/c30ROf1s//p9AhoRPw21KiNfiHPKKy46pBcgRb+yln7cyES4hKIz6SApuoUUv8Fqmi2wzQfmZG
	ypfFaPmJxnZr0zBYykcnpYor4SLKb1R/3uyk85Gq4OgC6eraY1ekG4lKn3oTAp7vV9yBrIG/qjW
	wWwCdg8S04Xp/zmkC1AqNzZyDPGLwE1YacVRvQhh1DBjkc4rDHOviF6rToyXInkm5BFiIRGn5+H
	/hiSkvidjsXbg7mF23bFK5Z/jdQ7L0i4xJlCsCzaSTB+CdxWDhzmo4ZLyU5V8b1XAh8mzKC1BZD
	8KvyoJbCCgOSGAJfRm5+i6CMtPn1Ca5A3jLbfx43/lEber29+BU4Waa/nXkV5dcODKT9r/glml6
	JWJ1MkYYWiu6vsZor0nFTTJvtAgvgotaOMQtAzKB2Ziw9JfZ2ZcO7A6M8J6c6vXrMyAxJLqnykB
	NgGfolaqWEma5XYkSP4d7PxlFpmOBYAbYSuUbwZi2Jy4ZYakx3yFaMGUKOlfjKNS7aSSjS6n0a6
	m6l8gY6Hu3mVDkvPC7rDnuISI71yfNJwKn8TV2pY2sU2Ndyckk5P5XTq4XYmQzBn0mOzWFLvFQW
	Txw0ar8qgzleN/YF1daP/MJRL/O8+a4sU2xXhj5pF8k=
X-Received: by 2002:a05:6402:4447:b0:6ba:889a:1d61 with SMTP id 4fb4d7f45d1cf-6bcc1f2fa16mr3827270a12.20.1796575475504;
        Sun, 06 Dec 2026 08:44:35 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm2708639a12.24.2026.12.06.08.44.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:35 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Wen Gong <quic_wgong@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>
Subject: [PATCH ath-next v4 14/14] wifi: ath11k: set up the monitor reap timer on every target
Date: Sun,  6 Dec 2026 17:44:12 +0100
Message-ID: <20261206164412.2654357-15-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206164412.2654357-1-julius@bairaktaris.de>
References: <20261206164412.2654357-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_164439_022768_34CC3260 
X-CRM114-Status: GOOD (  13.21  )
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_dp_rx_pdev_srng_alloc() sets up ab->mon_reap_timer only
when hw_params.rxdma1_enable is false, where the timer reaps the monitor
status ring. ath11k_dp_pdev_free() deletes it with timer_delete_sync()
on every target, so on IPQ8074, IPQ6018, IPQ5018 and QCN9074 every
teardown deletes a timer that was never initialised; with
CONFIG_DEBUG_OBJECTS_TIMERS that is reported as an object that is not
known. ath11k_dp_rx_pktlog_start() arms the timer on every target,
where ath11k_dp_tx_htt_monitor_mode_ring_config() and
ath11k_mac_config_mon_status_default() arm it only without rxdma1.

Set the timer up at the start of ath11k_dp_rx_pdev_srng_alloc(), before
the rxdma1_enable test and before a failed ring setup can send
ath11k_dp_pdev_alloc() to ath11k_dp_pdev_free(), and arm it in
ath11k_dp_rx_pktlog_start() only without rxdma1, as the other two
places do. On targets with rxdma1 the monitor rings are reaped from the
interrupt handler, and the timer stays unarmed.

Fixes: 701e48a43e15 ("ath11k: add packet log support for QCA6390")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 4f2fd68ca4771..cdc7754a65f95 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -586,6 +586,13 @@ static int ath11k_dp_rx_pdev_srng_alloc(struct ath11k *ar)
 	int i;
 	int ret;
 
+	/* The mon status buffer reap timer runs only when rxdma1_enable is
+	 * false (QCA6390), but ath11k_dp_pdev_free() deletes it on every
+	 * target and after a failed ring setup, so set it up on every target
+	 * before the first ring.
+	 */
+	timer_setup(&ar->ab->mon_reap_timer, ath11k_dp_service_mon_ring, 0);
+
 	ret = ath11k_dp_srng_setup(ar->ab,
 				   &dp->rx_refill_buf_ring.refill_buf_ring,
 				   HAL_RXDMA_BUF, 0,
@@ -635,14 +642,9 @@ static int ath11k_dp_rx_pdev_srng_alloc(struct ath11k *ar)
 	/* if rxdma1_enable is false, then it doesn't need
 	 * to setup rxdam_mon_buf_ring, rxdma_mon_dst_ring
 	 * and rxdma_mon_desc_ring.
-	 * init reap timer for QCA6390.
 	 */
-	if (!ar->ab->hw_params.rxdma1_enable) {
-		//init mon status buffer reap timer
-		timer_setup(&ar->ab->mon_reap_timer,
-			    ath11k_dp_service_mon_ring, 0);
+	if (!ar->ab->hw_params.rxdma1_enable)
 		return 0;
-	}
 
 	ret = ath11k_dp_srng_setup(ar->ab,
 				   &dp->rxdma_mon_buf_ring.refill_buf_ring,
@@ -5931,8 +5933,9 @@ int ath11k_dp_rx_pdev_mon_detach(struct ath11k *ar)
 int ath11k_dp_rx_pktlog_start(struct ath11k_base *ab)
 {
 	/* start reap timer */
-	mod_timer(&ab->mon_reap_timer,
-		  jiffies + msecs_to_jiffies(ATH11K_MON_TIMER_INTERVAL));
+	if (!ab->hw_params.rxdma1_enable)
+		mod_timer(&ab->mon_reap_timer,
+			  jiffies + msecs_to_jiffies(ATH11K_MON_TIMER_INTERVAL));
 
 	return 0;
 }
-- 
2.53.0


