Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D459D606A31A
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 03:07:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g0BetVaM;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Vf8n71/+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JZ0wt3xYWT/WBKP1oQxQ/VBjdbsIk2c5/wao1QaKCXw=; b=g0BetVaMvtv8p5
	YK0lA3P7KVMF0VG8OVNa2z4bW3baqzP0h4UOhF6yNpPlMGvcAhH7uEAtN5U9m+cX5lSz43JiQQkw+
	y1touJRM+HHVqUt5EMHIgeJfegSw+MhOy0EWIsK+Lf+zZehYOSa1tREALBxP55KROD+RVPi+tgmsK
	eV5vV9xOCeetxU5Y5kmH2Uy4h5kqXGiV4v5OjSymvUtY1MLHTqv+IAYTSBnXR9YENP/vCZKkCURUo
	p4XZZD/Wrp/g7XAsY6Y3JjLn5iAWTNVJ5nU7uxDyx5uyEuQ1/ofQFbIf7b22qgqrtMGaM/6WTTjJr
	JXIt0bKufcz2zsJy/q7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgChX-0000000C2dq-240l;
	Wed, 23 Dec 2026 03:07:39 +0000
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgChQ-0000000C2Zu-2jM1
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 03:07:37 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c50aaad19fbso171061766b.0
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 19:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797995251; x=1798600051; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JZ0wt3xYWT/WBKP1oQxQ/VBjdbsIk2c5/wao1QaKCXw=;
        b=Vf8n71/+lxndKafIGOMq8Xn7cMlKnUTEXkuczZEIJngH3ku+c0maSH8SvfWY3YQiv/
         ogv0lYOwZjCFvkULFUiI9ZNAd1lcGKcb16g2fJ6KzqMkO6QlzRBuwC+iUpIFUtamw/t4
         AK3kdNd+gLPQaMHB0C9xsHCVQ9EV4txpRYzFZdrFPLG/D8g1wzAKXoLRy73hp9B8ZtzG
         ZE42j5yV2ONlKyYq/kJ2EfS2JX3C/KdP7+VmBbX2iPlmAtXwRa9epFsnYQ1+3kVnRRzs
         dI16o4FdMP4Kyj1QwEsqrhtQ9VdfZpsrevepfH1MJds6aT8qXS4ovq/yFNzq+ySpNc4f
         AePQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797995251; x=1798600051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JZ0wt3xYWT/WBKP1oQxQ/VBjdbsIk2c5/wao1QaKCXw=;
        b=g0f4v30Qn4nZA2Qv2xh/8jef5DZuiesBI0UM2CUF0z4rRoFKgA3MOxm2rVgspXsIm8
         isTzCqrhjVcCz69yyJiBgfwhy8/gAqVXnDmyQgRKp2MIQG2ezpjqYqKHrkE+NLqaFCGS
         DiVue5VcrucvZE3SO6dXFbo5DHEjmLByLTYSMEczeJm/6lzVxCTTAGR1vEVknPWY+4EZ
         Vp8mB8l4L5mVfhL3W7fUG+3vW0wfDJJCUpZwIFpaHb85XHRZGvFaFy9TU69drqaOhrbA
         AI00onryFbTXF9jGEXfjGP7IZnYBKwelDkWCtOwnYRPrxGAHwcasjJDim6HM99EEvCF1
         gVZg==
X-Forwarded-Encrypted: i=1; AL+hErGqHDATXybWUxm6L0rELealkX7Wk3oagN/dhFvkxlnF+f4gNRgUDI3CQaTg0X5QB2z1tDrYG10=@lists.infradead.org
X-Gm-Message-State: AB4q+uFzabRqudt4DkkdxxVpt4h1mkKYVcVqzjHOYnUXpihjRB435gPA
	uBoSCEDA9K2Jy1xk8rdpiMFxntH3qIFFozIYurn7ZNPb6e1QLFORzZ5/IR+4X3QG9EqCW2NIBSW
	esYuJ1M0G
X-Gm-Gg: AZFdTZe+4V4ePxTahtWb8L5qKko7z4kPym725aptO3MklMob0a3WocBSBq6P3y74QGO
	U9tU4Qy7lfg+5uLBTqCI6Upen6V2AIYLoIzZyi1J+QwAQ7vLtNRXeRHf6orE8wkuBDtIUwenAre
	szCTJ+PDhIOtZWi/pjtrIADTLWxn6FC4hkQGENu0sMX8bjZVNOeCTiFNbMxfZ3cdKAbgN7wy3BN
	ooi05lyMIU0w7WA+nOmw7w+nn2aby0a4A/Pb9sS9Mim3b0kfjmMsUPAu6GKShPb5EiHAvJhSh6Q
	2mmwIy/1uQtC4OzjRovxhG2qyhbeTErbbrTA8GQlpzgdEkjjm6cd109/BLrxfyx31gB7aO/O666
	IssgLsNxmp+1VmQsQsui51qtWbPGaqs6mGnc9p7/+HVdSPW9ZtfuayCLCuPlKqtjUwWTiD/D1Oo
	ota1kWxj+le/pH1NS5CvaJzIGnqNJsfQnKfZEQLgN26oNQUU686h8z60ZEPLGwvF42VCYD/AZOR
	wACoFdNRziWwdvMN5L5Bw6oqzQpoT9XWoslaAEZ3XtG5acsryWYad3+NHLtMQRaYjpDoMacbb+3
	M9TIt+9M4dQj7DQ8mZMS9mZhTIa7RnFhrZuue8zqnQAMeXHf+6kBLr1qOdZ6Sq/xC+CD+D3dxYS
	VcXozsBPz6nlfJN82Jag0KPMCCSGYaDppZvIzsZZgaHD8+ZPiaR4Jx+cyhkOhh3+7ExhxSY/92l
	3t6UkN7ypjvtZBwGt3RGwgeRkVE+DBpxklby6VxcWG9fsEqc89CLLDSCY3dgXXxTXREascIN4Tp
	N0119cLZR/NtsBzxmDl+BHiEPR1gccwtH2idK2JtgJzX2ijEvMAcyty4k5ushOsomtN+xhzVPV8
	SRF+riryGdn9ypwSZe5pSH30AeW5j88NlA==
X-Received: by 2002:a17:907:a089:b0:c52:50e2:2028 with SMTP id a640c23a62f3a-c59ea946bb6mr282704866b.44.1797994877155;
        Tue, 22 Dec 2026 19:01:17 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:16 -0800 (PST)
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
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next v5 11/15] wifi: ath11k: free the rest of an MSDU whose length ends early
Date: Wed, 23 Dec 2026 04:00:45 +0100
Message-ID: <415521edae1cc18bb0a938996fab670d8a1858ba.1797994596.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994596.git.julius@bairaktaris.de>
References: <cover.1797994596.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_190732_714900_E224CD1F 
X-CRM114-Status: GOOD (  17.68  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_dp_rx_msdu_coalesce() takes the next buffer off the list before it
tests the remaining length. When the length is used up but the continuation
bit is still set, it takes one more buffer and leaks it, and the buffers
behind that one are handled as MSDUs of their own. The early return for an
MSDU that fits the first buffer leaves the buffers behind it on the list
too.

Test the length first. When length and continuation bit disagree, free the
buffers up to the last one of the MSDU and drop it, as the
pskb_expand_head() failure path does.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 40 ++++++++++++++++---------
 1 file changed, 26 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 7036e37c1090a..7188aad8d958b 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1755,6 +1755,19 @@ void ath11k_dp_htt_htc_t2h_msg_handler(struct ath11k_base *ab,
 	dev_kfree_skb_any(skb);
 }
 
+static void ath11k_dp_rx_free_msdu_bufs(struct sk_buff_head *msdu_list)
+{
+	struct sk_buff *skb;
+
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
@@ -1766,7 +1779,7 @@ static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
 	int buf_first_hdr_len, buf_first_len;
 	struct hal_rx_desc *ldesc;
 	int space_extra, rem_len, buf_len;
-	bool is_continuation;
+	bool is_continuation = true;
 	u32 hal_rx_desc_sz = ar->ab->hw_params.hal_desc_sz;
 
 	/* As the msdu is spread across multiple rx buffers,
@@ -1777,9 +1790,8 @@ static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
 	buf_first_len = DP_RX_BUFFER_SIZE - buf_first_hdr_len;
 
 	if (WARN_ON_ONCE(msdu_len <= buf_first_len)) {
-		skb_put(first, buf_first_hdr_len + msdu_len);
-		skb_pull(first, buf_first_hdr_len);
-		return 0;
+		ath11k_dp_rx_free_msdu_bufs(msdu_list);
+		return -EINVAL;
 	}
 
 	ldesc = (struct hal_rx_desc *)last->data;
@@ -1801,20 +1813,12 @@ static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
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
@@ -1839,6 +1843,14 @@ static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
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


