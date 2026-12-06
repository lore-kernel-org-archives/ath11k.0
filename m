Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF08A606A697
	for <ath11k@archiver.kernel.org>; Sun,  6 Dec 2026 23:04:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ezhilw08;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qXN+mNQB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=K/NfEdvYA07lkuHyNo717g/XlAnj1IJbta5uBdUKOcw=; b=Ezhilw08hyNS54
	0MCUwgP+33H/h5OYOqy4FGVeDVt5BgB0nGzh6Emlp1K0q2SC+qOTb7Z5xgVpc9b+DUgP7fOxKmTRH
	JfRoTGAhoNsX70Yk0nroD2rXXBvl9J4REzSbWfDAlIaQpWIaGKtDJG+WwyA3n8gbNzgbh7uU916t8
	EaFaClXyGWKRoeJ8OaNWxIlw2cz6NGuqDZP8koGo1H9Ut3Bo4Sxu9812iqV0P4KW/Kef8Rlmxglx5
	sUUQmn+m4zgN21jHx0WK3xH7RPQ0DHh1BR8tf+9bVkVn/FGVFrOa0hW1VB3sVBaFekoi1vI+pxLHW
	fBfcvvYFZJzZerxwyThA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLHn-00000004Bxg-1dua;
	Sun, 06 Dec 2026 23:04:51 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLHj-00000004BnI-1rWg
	for ath11k@lists.infradead.org;
	Sun, 06 Dec 2026 23:04:49 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c55429585ecso149139666b.3
        for <ath11k@lists.infradead.org>; Sun, 06 Dec 2026 15:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598283; x=1797203083; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K/NfEdvYA07lkuHyNo717g/XlAnj1IJbta5uBdUKOcw=;
        b=qXN+mNQBwiuGk2HCC5RpSLtQewvl2AK/hu88SFbBTEINnLuHzZ+YsF0p21NeIjigb6
         Nv10/hfLVXMw24fICW1WFG21lYYhFNI+Xqv/UVjO3CC7RiS2ePZTN0kQnhyX4q3pwgzB
         Wn1usB2x+seTbVrX5ZRmT1tH7NqCz4p6plc8sMxpsUl6nhUaKzf3YAgbRLLYxZ2hQrWf
         PWwt9Zme3EG/bErY9M9aczguhvtFxAGsU2RYTJfAxZ0WciO7+nUozmd+SWS8OcIBmz6i
         tl6OmrxR6ul5Xb14w/YZwxQDmY7Sgd9ITvUmD0B3QAWDrqTMZuecMFA/cYsy/JuyaTIi
         ZXIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598283; x=1797203083;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K/NfEdvYA07lkuHyNo717g/XlAnj1IJbta5uBdUKOcw=;
        b=LX3y02ZZ5VLpi96tGfXSHUwhIja71EBMkg9rLgMEaycHbJ+0BEWvwyfcI/sGzqCuiY
         IpU4uubT9IPA3x0Krg7gEVN3QIsXU6y2ldL8FjMvfP5g4J/oHaJsLZs5mzClACLTjTO+
         34C8hOCmaUjL+X2Ii2BdT9TPtaRknvKR30QJaRKbjrDvyCu8D0j9WaniMXSaHMgZpCyD
         ZWwYDsr+ydhPQr+/b8QZdNj1tyiyj0GAIgWqmNk/Genqe3DKXLVIPlUfc+hHMDLcgZ3q
         rN2i+9t0Do5D0JKD8lfKccdETsIrg+ZImU5RiDl2u7QK9pLyHJ4x4AKFRGN8MkHsgs2F
         L5WA==
X-Gm-Message-State: APuU4Z8C5cJaUr0dhiLGXE7esWZ7HOWzKk5COd8o4aG7g4iDDYs3AstX
	Wt6wSFu1AZuoPJX0Xx3WvF2xxmZ9KXvf65+CLbRTOHqtrO/g9DXXYyqPHvZzfLzwFQ==
X-Gm-Gg: AZFdTZfReLHFcDqI++aGAhqcjCsdxvjQmOvG1Rp8ctOLwv0Df2rtf1zIAd98qP3fV2k
	jjhfbjStTYUctMs4tj38F7GLkKoKHQUYIcQY4AgSexdnozgMtsu1ESjGrUNVD10wv2BzOw5awZr
	bFSBsGHI4grCAqr2+iOLwEbdStMKZwJ6fLmuCCi49hsN70Nlb6FbmU0CkR1UxjEfp3ahDVBf1tQ
	nOxMbruboOaISavbxwtUWwB3UwCC4j2ZWm9bVF836ZgAsuV5X/bNvnWR23PkrgPzV5rpbwTtltt
	8gHQen7d6piAPNz6jQ8uuIyQuwXLt+LWBgOlCzooCBmqqKxxb2qtPWsFGDL0npaMVEeyPewpLwo
	dgoKnu8N7XVGLO7Kf+AUYidaWYRv6yOkwqXdgHYxKy/lK7DIrxN18mBw8utqNSeJh8iLUV+jU6s
	kYfpmpVB5iqiFSEg4LxQQ4Ztc2gVuIjCIMtF7VYbtpHEEV896rwGxI9m+JLHTP5Bpez3pXummQY
	GxF0PHVrm+zRHC2xfYNBxrHtw3CubinyxFtFtQ46GMV2n906x4Je5psRnyVad0CsS2x4CqwUALK
	3LSsEzs5p7gi/dhT1ligbtaWLl/0vZWxTlCZiPk76XS6U08YdwIAbhUNa14pza5b2HiNkfcnvfH
	T2VPfrob1WaW2w55GMfYlDm7cQ03AYw/xs0TIqIU6TS33MJvBePm0IJxOA6qK7DLAJ0VPz8UGac
	LXSOL1BLxoMY1EpzXUgP7CScQnSzuX7xgcgyQfEGBRiO9MIMm3UVEAUzToFQ6DwKiAqy2FsX8cS
	zAITPNQkwGsIB/ltwG9z+ZxFK8PXNGtpkmSG+0mkPO1VgsXNRDormQnYebZ179QDcdPhRLhdH9K
	cVA/v86L7b3zkv0dYEA8+nQiEjgFmGvuxNxHX3STwp8=
X-Received: by 2002:a17:907:7b99:b0:c52:6163:7068 with SMTP id a640c23a62f3a-c5262542f2fmr468507566b.33.1796598282860;
        Sun, 06 Dec 2026 15:04:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:42 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Maurer <fmaurer@disroot.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Wen Gong <quic_wgong@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>
Subject: [PATCH ath-next 03/13] wifi: ath11k: stop the RX replenish retry timer in the CE cleanup
Date: Mon,  7 Dec 2026 00:04:26 +0100
Message-ID: <20261206230436.620621-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206230436.620621-1-julius@bairaktaris.de>
References: <20261206230436.620621-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_150447_522137_C181A65F 
X-CRM114-Status: GOOD (  11.49  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_ce_rx_post_buf() and ath11k_ce_recv_process_cb() arm
rx_replenish_retry when a receive buffer cannot be allocated or DMA
mapped for a CE pipe, and the timer posts again from
ath11k_ce_rx_post_buf(). ath11k_ahb_stop() deletes the timer before
ath11k_ce_cleanup_pipes(), but ath11k_pcic_stop(), the hif stop of PCI
devices and of WCN6750, and ath11k_core_reconfigure_on_crash() do not.
A timer armed before either then maps and posts new receive buffers to
the rings that ath11k_ce_rx_pipe_cleanup() empties without the ce_lock
the timer posts under, and on PCI removal it can fire after
ath11k_core_free() has freed the ath11k_base that holds it.

Delete the timer in ath11k_ce_cleanup_pipes(), for all three callers,
instead of in ath11k_ahb_stop() alone.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Fixes: 7f4beda2ba03 ("ath11k: pci: add HAL, CE and core initialisation")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/ahb.c | 1 -
 drivers/net/wireless/ath/ath11k/ce.c  | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/ahb.c b/drivers/net/wireless/ath/ath11k/ahb.c
index 27d01411b6e9c..5dd2b2e7b29ec 100644
--- a/drivers/net/wireless/ath/ath11k/ahb.c
+++ b/drivers/net/wireless/ath/ath11k/ahb.c
@@ -402,7 +402,6 @@ static void ath11k_ahb_ce_irq_disable_sync(struct ath11k_base *ab)
 static void ath11k_ahb_stop(struct ath11k_base *ab)
 {
 	ath11k_ahb_ce_irq_disable_sync(ab);
-	timer_delete_sync(&ab->rx_replenish_retry);
 	ath11k_ce_cleanup_pipes(ab);
 }
 
diff --git a/drivers/net/wireless/ath/ath11k/ce.c b/drivers/net/wireless/ath/ath11k/ce.c
index 1e08b0970b148..c0655a55a8261 100644
--- a/drivers/net/wireless/ath/ath11k/ce.c
+++ b/drivers/net/wireless/ath/ath11k/ce.c
@@ -866,6 +866,7 @@ void ath11k_ce_cleanup_pipes(struct ath11k_base *ab)
 	struct ath11k_ce_pipe *pipe;
 	int pipe_num;
 
+	timer_delete_sync(&ab->rx_replenish_retry);
 	ath11k_ce_stop_shadow_timers(ab);
 
 	for (pipe_num = 0; pipe_num < ab->hw_params.ce_count; pipe_num++) {
-- 
2.53.0


