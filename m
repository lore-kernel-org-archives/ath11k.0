Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C0960A263B
	for <ath11k@archiver.kernel.org>; Sun,  6 Dec 2026 16:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F5Dh2Juy;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=MqnJ1hQw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=C4/wOMFLubnnLqdSAau8iyZc1KCU1vtPD80JWdQoCsI=; b=F5Dh2Juy9TTXdh
	ThGnjzw7cZGn9B+xMJuSUy33iKXNqyoFCk8WLPpYK2lM20x1tlQLua65JPvnBzrzgax/dJ48ZZgxf
	PyumBgnA1xhX2iAj+hXB8LRDOvhiL2zBki/bbwHU2z0gOvInHpzPFtIh3MlFvvL2cGVskDAxFG6M0
	bjHMbKia20pzzYMAtYPrC+YctTwSD/tzsvypGvOW6XyuyrJs7qKZkIVhMvjA0Gz2s1fPZVdAqBJzn
	j46WquwCsZOG5z6Odl9XXieSHPXgTA2kxCs0uu3t0O9rwSc/VWnwSXxcFh16ray8MsfDpeIBSEqFJ
	BEKABLPKsD2kSmyASb/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLo-00000003lvi-3D0R;
	Sun, 06 Dec 2026 16:44:36 +0000
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLh-00000003lWj-30xk
	for ath11k@lists.infradead.org;
	Sun, 06 Dec 2026 16:44:33 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c527383d51eso254057766b.0
        for <ath11k@lists.infradead.org>; Sun, 06 Dec 2026 08:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796575467; x=1797180267; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C4/wOMFLubnnLqdSAau8iyZc1KCU1vtPD80JWdQoCsI=;
        b=MqnJ1hQwSHyY3pDVII+S6j7N24aJAP7MXwDmjgSJ+N5INI+RdF974E/okKEmPXAkzR
         JyJ08OvJh/b2/RTiA+f2lk5zu1uayCGbaQBb4zLp/FzN9+KMQoSXShA7OwPSa1xKkXtg
         IREFxk9jG7UH3QJ6Sgtn+UmoeJImjA7MgS5ah12wfgIBnxJgzGB1D1M8f5c2CO33NXKU
         agZn8DR6KaXOOV2rSm4ne6AROKFQ1AI4dMHLNDB7UhkGQBzKBi5b6ZCcPiT3QlkOKz/R
         QOX/73VNxZOtw+D/5LtKatvKEX+a31jPJXpa+l33R0j6jfAUTf6ucPXmcWGffo1H2ZYk
         pdRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575467; x=1797180267;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C4/wOMFLubnnLqdSAau8iyZc1KCU1vtPD80JWdQoCsI=;
        b=NYIm6guttw0zIHpmNxUL3C2A20kCzIGv+mwcGkERtpWAwC58lYJ+X9hwGg1ju6xtdl
         ylceB6P58I35RwaYDIKflq+C2Pf3D5vl4ZEtzAo4s0ijOUXjOudWhpXIbp8g82Ic9O0y
         a1zc1RBZ+N7p5IIBrCjcfa3Xqq6uU/yQz+6/gz3MMoPN1Sqi/tuDoL42e/JjCtB13V4H
         /mnd6ER7E1OwoOgXEilhZ17GtGeHjj9lKKZHyX6wfyyR0ML7qwMb5UUqkrUyPk+QyWhD
         IvsTSOv6O1f00d51F+g+4UBMPLnEMERKcBkch0nVXr867tplWrYaFbmhPPaz/B1ss9Vv
         eoHw==
X-Forwarded-Encrypted: i=1; AL+hErHd+5ohhtIB3s9oOi328URW1lwBEmk7gFAshsQSI8zKnlJ89oH9KQ/xjrxCMkATySRmE0frY3s=@lists.infradead.org
X-Gm-Message-State: APuU4Z/9ah6TEUuh15rv5ccXHji0wd3GdHsk7fRyBBFFjNAs7toeqccc
	xdEVe8MVHjeds5R/VNvWSHsNvALaK8rnH5ZZz3sME9RaETbnNBJLGBLMXx99Nt3l1A==
X-Gm-Gg: AZFdTZe8lj/EbSZPmZFEFhiBul1uNrqx+Vix8KtM1RLusLX17ZIorz+ed8KzNMkStOX
	ZIZBF1BRw0YeLkix4R84Lttjg7Vbv+cN1xBZnJWeb4n2exxWMkJa++1t3ct1VGtcUxRbOU2Ol2S
	HoQD+4QuT9GEoPBiuFx1rp4613uTucc5n60V2eq7NVNJvcSasbeJmqImVSt0V555eGCxYMbrcpJ
	cZSp0DkLlNEUObAqBTESiUw4GiH5b+aN9yM0GE/iFoKPlmvwUqODwinoARHXyHI+yjZfn4lVsBc
	vMIygwS+eIaieazzTNwfCtxc7yVDqnx1PZRpy3O/N2RtUg4i+m8HvaRw9KyDrjWGWHZylkAIcME
	syN5WaIcYB+ytrYqhDn2FiZqd1710s94NZb6DD9WbEC1B+4C81alqv0sj5KSldphivT3OojPS5E
	KKQcuaGCwiyczSd+CrV4ker08casgtelB31G3p1MNZu47CZrvhAI6ppjxUoDfxbxKp5V9MeR1Cx
	ErmqYKcH+Rez0GBUodbXa4UCTQhY7A2ayL5syyFp17F2R5vZgm7l+TmNUYza9q20z/MW3DE3zqC
	LTU77V4l9LehV2L4asUFrEbf06loAayrc88hN7jvdZlKpJAJ8zYbWRfPMLxIYwF0otCUA4QRExf
	0xxHFeDLpJNsExnhcKq3bd+X3yDZYzhCS4sXxtrs6VG3twQTvdLZGF31qOIpCvsOgZ/dCEh+L9M
	RzCAZMk6bk6aoO90zi6BZ9IqMo/9NRW6M2+GyXuRxrLSEczeNWF4xBbsysJa9JFsAmMjNpT+bCo
	GSdCAa9R5Qrgiy7vWgAFjmGbjLBm1sRqwNaBeLVhIdRU1RmT96sF8ziLyJccOan/N2BtMj8pHkq
	SgRTZauIwsAGrGhj1tpsGdhK22SmetVEAnznqaO0anc=
X-Received: by 2002:a17:907:d91:b0:c55:4a9e:a88f with SMTP id a640c23a62f3a-c554a9eae1amr127992266b.2.1796575467031;
        Sun, 06 Dec 2026 08:44:27 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm2708639a12.24.2026.12.06.08.44.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:25 -0800 (PST)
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
Subject: [PATCH ath-next v4 09/14] wifi: ath11k: free the rest of an MSDU whose length ends early
Date: Sun,  6 Dec 2026 17:44:07 +0100
Message-ID: <20261206164412.2654357-10-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206164412.2654357-1-julius@bairaktaris.de>
References: <20261206164412.2654357-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_084429_825616_7496DDEF 
X-CRM114-Status: GOOD (  18.64  )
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

ath11k_dp_rx_msdu_coalesce() copies the buffers of an MSDU that spans
several into the first one. Its loop takes the next buffer off the list
before it tests the remaining length:

	while ((skb = __skb_dequeue(msdu_list)) != NULL && rem_len > 0) {

When a buffer with the continuation bit set brings rem_len to 0, the
next pass takes one more buffer and ends the loop without copying or
freeing it. The buffers of the MSDU after that one stay on the list,
and ath11k_dp_rx_process_received_packets() takes each of them for the
start of an MSDU of its own.

Test the length before taking a buffer, and when the loop ends on a
buffer that still has the continuation bit set, free the buffers up to
the last one of the MSDU and drop the MSDU, as the pskb_expand_head()
failure path already does.

The early return for an MSDU length that fits in the first buffer
leaves the buffers after it on the list in the same way. Free them
there too and drop the MSDU.

This takes a descriptor whose continuation bit disagrees with the MSDU
length; with consistent descriptors the last buffer of an MSDU has no
continuation bit and leaves the loop by its break.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 41 ++++++++++++++++---------
 1 file changed, 27 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index b7483c5d40adb..dd1197f849f98 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1755,6 +1755,20 @@ void ath11k_dp_htt_htc_t2h_msg_handler(struct ath11k_base *ab,
 	dev_kfree_skb_any(skb);
 }
 
+static void ath11k_dp_rx_free_msdu_bufs(struct sk_buff_head *msdu_list)
+{
+	struct sk_buff *skb;
+
+	/* Free the buffers up to the last one of the MSDU */
+	while ((skb = __skb_dequeue(msdu_list)) != NULL) {
+		bool is_continuation = ATH11K_SKB_RXCB(skb)->is_continuation;
+
+		dev_kfree_skb_any(skb);
+		if (!is_continuation)
+			break;
+	}
+}
+
 static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
 				      struct sk_buff_head *msdu_list,
 				      struct sk_buff *first, struct sk_buff *last,
@@ -1766,7 +1780,7 @@ static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
 	int buf_first_hdr_len, buf_first_len;
 	struct hal_rx_desc *ldesc;
 	int space_extra, rem_len, buf_len;
-	bool is_continuation;
+	bool is_continuation = true;
 	u32 hal_rx_desc_sz = ar->ab->hw_params.hal_desc_sz;
 
 	/* As the msdu is spread across multiple rx buffers,
@@ -1777,9 +1791,8 @@ static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
 	buf_first_len = DP_RX_BUFFER_SIZE - buf_first_hdr_len;
 
 	if (WARN_ON_ONCE(msdu_len <= buf_first_len)) {
-		skb_put(first, buf_first_hdr_len + msdu_len);
-		skb_pull(first, buf_first_hdr_len);
-		return 0;
+		ath11k_dp_rx_free_msdu_bufs(msdu_list);
+		return -EINVAL;
 	}
 
 	ldesc = (struct hal_rx_desc *)last->data;
@@ -1801,20 +1814,12 @@ static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
 	space_extra = msdu_len - (buf_first_len + skb_tailroom(first));
 	if (space_extra > 0 &&
 	    (pskb_expand_head(first, 0, space_extra, GFP_ATOMIC) < 0)) {
-		/* Free up all buffers of the MSDU */
-		while ((skb = __skb_dequeue(msdu_list)) != NULL) {
-			rxcb = ATH11K_SKB_RXCB(skb);
-			if (!rxcb->is_continuation) {
-				dev_kfree_skb_any(skb);
-				break;
-			}
-			dev_kfree_skb_any(skb);
-		}
+		ath11k_dp_rx_free_msdu_bufs(msdu_list);
 		return -ENOMEM;
 	}
 
 	rem_len = msdu_len - buf_first_len;
-	while ((skb = __skb_dequeue(msdu_list)) != NULL && rem_len > 0) {
+	while (rem_len > 0 && (skb = __skb_dequeue(msdu_list)) != NULL) {
 		rxcb = ATH11K_SKB_RXCB(skb);
 		is_continuation = rxcb->is_continuation;
 		if (is_continuation)
@@ -1839,6 +1844,14 @@ static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
 			break;
 	}
 
+	/* The MSDU length ended before the buffer that ends the MSDU, or
+	 * the list before the MSDU length.
+	 */
+	if (unlikely(is_continuation)) {
+		ath11k_dp_rx_free_msdu_bufs(msdu_list);
+		return -EINVAL;
+	}
+
 	return 0;
 }
 
-- 
2.53.0


