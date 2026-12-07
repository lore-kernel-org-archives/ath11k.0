Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2D6C60A260A
	for <ath11k@archiver.kernel.org>; Mon,  7 Dec 2026 07:28:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RBCt/RiM;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=DiN8Yi27
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=q7TBf0pnNBYTIsE1CQ6Xzeg+pKKtEl3QJyscbKpSBd0=; b=RBCt/RiMwraZrL
	svq0qofX294wLovLfE/Vc9ws9fyLU9G5RPzG3TwTNoIOoy/miVn/j436Z8WYNHkm6f1LYEFYF8oid
	rHbBcPG09UI2na4mVEoG+73jBrkiGgIeymLHfa7y6FeM4+ZgzWFsbjRBQ8xYLVWFFBGDYymRLK0+u
	tLI9D5WE6W+u3wgX+fAP0BppgPOCyA5CXGA3yJNa3F+QMM5lvXrjqLQFXMLMLzqjK5iZKyJxINv8v
	LnwIdzCWuCJM3TmogCdlME/+Wxhfj96hwffiYysQFibmoj9oNRvVRfUUjaG6WWQZwulXJxnjLEN6h
	YRCo2Xfqjff+RUnBGsWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaT8v-00000004mfp-1YUL;
	Mon, 07 Dec 2026 07:28:13 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaT8r-00000004ma2-3qVS
	for ath11k@lists.infradead.org;
	Mon, 07 Dec 2026 07:28:12 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c5551b16381so110036466b.1
        for <ath11k@lists.infradead.org>; Sun, 06 Dec 2026 23:28:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796628488; x=1797233288; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q7TBf0pnNBYTIsE1CQ6Xzeg+pKKtEl3QJyscbKpSBd0=;
        b=DiN8Yi27qzLARFcytp0TQUlbLKNqXlX4knq3BwyVxC1VMv7jKS/ZHijV2F1/TZrCcV
         bBBCIn/Mk9LWegh5a21lNY8XwEBn7XDFXoBz6WdrLrqVca22KhCguHaUu12HdIxeKh0X
         3CzUoqdHGs0gVvOVo5H6S7I/h7DOaIUrK9FMP8FA0kBhx/t6wGXFOWb88absDrKaAmoe
         inDXtEHcuqTLLlZl6jU82s1n3S3jq8xr0K4W4hd30xEBvZwia+47UojuqMKDp9ofDpdL
         It5q2IJC4bOqQbSq5rZSkGE+H/mw2njPFBBLtetqRj9DelG62sq8EjfFEoSHfe/FYSwO
         MTLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628488; x=1797233288;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q7TBf0pnNBYTIsE1CQ6Xzeg+pKKtEl3QJyscbKpSBd0=;
        b=xFZlSn3KT+3kNnVAEpVHPk6mvRWqsAlyoHXeXSFIXdCmZFLjQEBjIOx4HlsCGjN0fN
         9jGoSUGFWDB8a9NQqyCNC3BMNAVE0CGzdZPgL91EBW2kCXgAwMXNVAoaVPMjOVt5dNgQ
         YWsoOfxu0TJPBuhAABaU+76aSLqt+HjGWwTyLJjgR/KxV9U0t72c5EYJhX+/XMImKfF9
         6nALG9m4BDaS0CyZzWkMDWGFAdNnJhUMOXGclfSNcz2Ed/ifPVr9qCN+mlwJbliCJ5dd
         Q2MUKjdC7X9ckJL3o8zBL8G3XQbGw+pt3CWGV3xSBQwxQRQoHgOdOf3Pi202OT/G21/U
         dYMg==
X-Gm-Message-State: APuU4Z+s4QnC4EVffbptoXrTKpkPUj1De17Wr3ODuqJXSBiTl2gxsmkk
	pk/LBlf+OZooC7d/iONOCfq1bLa26iJ6L6Z+eYHfMvevmT/FUIzvkFIqZ8+iU+KgJ/q/9SpiEJo
	2NPT1HJzG
X-Gm-Gg: AZFdTZePse5BddqGLhreud6+60gb9ZETWGuSG2RTeX/08dToAFBAMfCauKgrxINy6IV
	z3px45FXitKcsczKDlTX6aCiu4XkeYNfFm171PxliveBFDxmr3n8+R16ahZxVQko+Mw8clY9pvc
	QpMdate7nBTKSE/k0zYMr5KFK8DpqDwPG0ajLZfwWGkiztMIlA8BLLFzVCL6Jyiv3kz8zyB+D6m
	x24aL/PAWGxlf9KMHW0BvlpAzypTfCUyjnpTrYITYC+k7RMCcL48fT1YMprc5gLP1n5N8bz9hMA
	2UZTtmjoca3DnJgvOhj9RH4icQv4+ja3WQBhK84vO2MiWnRS64OMXa+MJw66C8Egu2BBIpzbk81
	tSLHW19JI7XuJathu0HwARgoCtxNa4cIi2y1gXOwVwSChPt0xmosL11GJAgSVR17ytOaWWMY7BL
	ulrciRpSCbQpZxhMXS7imXm3r7nDL0JSAi7wVQvJASs3e+RvBX8kludu8AxQe1XIc+ui3bqgigp
	0GgtN6v/W2fQd+47+ZjfCCRjKz6Ddf/ToTs2eZA79ath2yMwJbJnIadUgTxr37WyPSfej8URfo1
	P7uCWgsxlOWvSZl/SgavzibkwkNQ3TpMb2V3eNT0eHspfPpWH9zfp/hQW48tD+lybFrd+uMrYCK
	xyU98u/iLVSsWzIuWn5FBbFEXCVenUGzMyoYiOu8hl+lVA6pIqJIn3cAh5X8dhD+i3qREx6+zqt
	MDr67x4r8CFFJhvAmJCDi4KAWbWGrVQYBZfhPDWnDrDq+9DBfSjflxZGz657HH0FsUrMEWzZ+hZ
	XWaVUC8EyGh7rUCNFKSPU0XDwqc8aHLMh5cHNLlmAD3ZUQGGBhpUKF+RUcsoF44C6OmuIVASuRL
	58/9p9WhkuRIhwHeV7CMfmhOsbKBevJDppC39CZTiPo=
X-Received: by 2002:a17:907:d649:b0:c55:61d3:379 with SMTP id a640c23a62f3a-c5561d30517mr90602566b.30.1796628487876;
        Sun, 06 Dec 2026 23:28:07 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff0c6.dip0.t-ipconnect.de. [84.175.240.198])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b92b1sm400830366b.6.2026.12.06.23.28.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:28:07 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Praneesh P <praneesh.p@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Mark Ruvald Pedersen <wabsie@gmail.com>,
	Rosen Penev <rosenp@gmail.com>
Subject: [PATCH ath-next v2 08/10] wifi: ath11k: take the refill buffer lock without a second BH disable
Date: Mon,  7 Dec 2026 08:27:49 +0100
Message-ID: <20261207072751.1536114-9-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207072751.1536114-1-julius@bairaktaris.de>
References: <20261207072751.1536114-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_232810_394524_63C29831 
X-CRM114-Status: UNSURE (   8.86  )
X-CRM114-Notice: Please train this message.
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The REO reap and the refill take the buffer table lock of the refill
ring once per frame with spin_lock_bh(), inside their hold of the ring
lock, which they take with spin_lock_bh() and which keeps bottom halves
off for the whole loop. Each unlock then goes through
__local_bh_enable_ip() for nothing: in a profile of bridged uplink at
900 Mbit/s (IPQ8074, one run) the instruction after that call in
ath11k_dp_rxbufs_replenish() takes 0.43 % of all samples and the one in
ath11k_dp_process_rx() 0.13 %, and __local_bh_enable_ip() itself 1.23 %
from all its callers.

Take the table lock with spin_lock() in these two loops and in the
refill's error path, which all run under the ring lock. The other holders
of the table lock still disable bottom halves themselves, and none takes
it from hard interrupt context.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: no change.

 drivers/net/wireless/ath/ath11k/dp_rx.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index f112a6613081c..cc34161007e46 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -500,9 +500,10 @@ int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 				goto fail_free_skb;
 		}
 
-		spin_lock_bh(&rx_ring->bufs_lock);
+		/* bottom halves are off with the ring lock */
+		spin_lock(&rx_ring->bufs_lock);
 		buf_id = ath11k_dp_rx_buf_get_id(rx_ring, skb);
-		spin_unlock_bh(&rx_ring->bufs_lock);
+		spin_unlock(&rx_ring->bufs_lock);
 		if (buf_id <= 0)
 			goto fail_dma_unmap;
 
@@ -527,9 +528,9 @@ int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 	return req_entries - num_remain;
 
 fail_idr_remove:
-	spin_lock_bh(&rx_ring->bufs_lock);
+	spin_lock(&rx_ring->bufs_lock);
 	ath11k_dp_rx_buf_put_id(rx_ring, buf_id);
-	spin_unlock_bh(&rx_ring->bufs_lock);
+	spin_unlock(&rx_ring->bufs_lock);
 fail_dma_unmap:
 	if (!rx_ring->page_pool)
 		dma_unmap_single(ab->dev, paddr, skb->len + skb_tailroom(skb),
@@ -3160,17 +3161,18 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 
 		ar = ab->pdevs[mac_id].ar;
 		rx_ring = &ar->dp.rx_refill_buf_ring;
-		spin_lock_bh(&rx_ring->bufs_lock);
+		/* bottom halves are off with the ring lock */
+		spin_lock(&rx_ring->bufs_lock);
 		msdu = ath11k_dp_rx_buf_lookup(rx_ring, buf_id);
 		if (unlikely(!msdu)) {
 			ath11k_warn(ab, "frame rx with invalid buf_id %d\n",
 				    buf_id);
-			spin_unlock_bh(&rx_ring->bufs_lock);
+			spin_unlock(&rx_ring->bufs_lock);
 			continue;
 		}
 
 		ath11k_dp_rx_buf_put_id(rx_ring, buf_id);
-		spin_unlock_bh(&rx_ring->bufs_lock);
+		spin_unlock(&rx_ring->bufs_lock);
 
 		rxcb = ATH11K_SKB_RXCB(msdu);
 		ath11k_dp_rx_unmap_buf(ab, msdu);
-- 
2.53.0


