Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 191EC606A327
	for <ath11k@archiver.kernel.org>; Sun, 29 Nov 2026 00:31:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W1QXXpQR;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=xSY1kRzR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=C/wLb1vx+EuYJBLYTvZGevE21Id0qZI6aBsl1mGGb5k=; b=W1QXXpQRdxpXxw
	FxcvDEe+xqa0xCX+OB4t2TZpAz2DZGxf/oz7y9dVocnj3/xSW4nwtjquJJb8AqerUMMzc14kvFlwT
	IMKR/p1GZABOS0/iyUQ8n7nnm/h9roJZy2UH4x6OZ3SnMPOeJ+YvvEws3TP8lXhqHhVwCCs+8ziuc
	xSeOaZwZzHGK3/vMy0/81CAGE2+ryERG3jP/RfpaVNYN9JkJrZr/3wtrgaNGEKx2xnt7haqDe/EQc
	xf49Z7gdyesPPEo3tvJ3pUq3W3aD6GaQroBO6Zeky1BSfv28DHc0NWhAXxfkKLexus6p9Ku+qx6vB
	o5qU3OW8x70GYxv6hgYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXSon-00000001NaY-3BI3;
	Sun, 29 Nov 2026 00:31:01 +0000
Received: from mail-ed1-x533.google.com ([2a00:1450:4864:20::533])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXSof-00000001NN9-1vtB
	for ath11k@lists.infradead.org;
	Sun, 29 Nov 2026 00:31:00 +0000
Received: by mail-ed1-x533.google.com with SMTP id 4fb4d7f45d1cf-6bab10842f8so11338603a12.0
        for <ath11k@lists.infradead.org>; Sat, 28 Nov 2026 16:30:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795912252; x=1796517052; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C/wLb1vx+EuYJBLYTvZGevE21Id0qZI6aBsl1mGGb5k=;
        b=xSY1kRzRCoMKKAddsAxtn/4Vc3Cnwn8XrYxCERvdiH3SqQ2oSwj6qLTMiSHfIcsCN2
         Urqr4VNTmGflzOTVrILAYqcrYoguwy6rG5OgsX6HLv70730cLCLbEf7QJwV1T0ac+00u
         ca3oJjWyBXkJcV4DhsxbQQMx8m1E0WfwEN4QO7DH5YoLmTJag8CIEeypFKqnZAq6hYFL
         7YJl3jsCBMkmbZxu7tfsUvl/uVXoQORvbvkFnhlp0YPKpWRuwLJmzi6CtY09kBl10ujK
         YmUu6lLieDqhA+vwB1ffXH0NkxZE8c7RDjMzywrmwBwKiNEwkQbmyhKoz8GEW7hIgTWa
         93Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795912252; x=1796517052;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C/wLb1vx+EuYJBLYTvZGevE21Id0qZI6aBsl1mGGb5k=;
        b=cBGAkjYyg5fnNGPQiEckt5mqi/VMXnllFIyl1XEaCMtGSXfaGvsqAiHD7NjHhTanRv
         6u4BsauW4jAYggbt5IovocAmLP0X3ZqWdvnJajbBL+9Voo28IJm6h4xyBaUJGsGcCyR8
         A0t8xVtK20T1SClAoWBOdffrdSaRv2lZTD2k8IBjV9YK+Ifs86iTsr+fEKerYy+yKF8Z
         N0P1uW1QBWTuepvSiFsLsPKxZBHtB3mYwZWRnTm85WCpucUAN03S7FeJDPMGayVLRpxU
         RbJ/MLDItORLgri0fTlF8mf7cCi5i1mpixIZpjHevH83JqplYH6thsSpNhi6zJDNn0ct
         ZGUg==
X-Forwarded-Encrypted: i=1; AL+hErF9ohE7Cch3t3OQyUNUVS3Wz6t2iaOsijOyhEOb41ESuokkDwxxE++3aoI5xZ0V3KMbMQ0zaII=@lists.infradead.org
X-Gm-Message-State: APuU4Z+W3nBRvAZqsA5skC3I0CNxUeUxUE+vHCsN9sr+WCiaVaKVz035
	kSZ41B6Ho2nkysie+zDoSMSF2DjeMrczziHXjxrNzrN0kb3C6lRhu7rli3x7NmQZ/g==
X-Gm-Gg: AZFdTZf7nafWYXGFMcKllxbPjnVLwuowmjnY9m/IG6PzNFkzdVDoSf2UFVbKMRvh/iU
	QLcO7oe2i+fL3v/uG3kmF8X4ICRIKFBKcikK0NXup1Z8DBzSwQQRqGDcbTwaduWMd5cZwPeEflq
	BWgpiGarwDDpdd8FsynP6jC8qWS8nfJqu98mJRWZwoFhKRBojzett/zYJ9AFvsjacgwe0c3Kuwe
	BrQE2xcQaqZWAy3RQfbgVf5G4bguzbrZ/nuL1BzJgbuzaoq22+egL8jKVfWxQINDRriwBbGcQJR
	vDV6lO0fF8rKF/Kd3bUNawDKm9l3xiHEMzXFFqEX8CzvDr+dCu5wV/wdj6orxXn6JTN3+NXlURA
	U99Obhs+A99NrNKXjh3/SGbfdXcZQsxhTIZLo3hej/sjxYMXgVPoFBJN6KaquKi2IkGb5HWz1N8
	quK4XPRT22FqF8Z5V12D3f5tXu/XxrUJWZ+dYgxT6bJr2eBrVQV70/PerNNBxLmLqUqRdBy8nhX
	gK+NpM8PpGjOuhC9/vRf9CP1cKChtxW1gsZWIpzltyKzXprgNHhkeLb8Cu/Y+nKvocog8xWCYhf
	J4P0kI9Th6tJHrzV9FBNy0UNhTFOiYb27xGTFhr+kUo8VkOXd7QZjxdwVSGfM6WXLpfBXwr90CI
	5jlR5FiF/AX7XcB+hsXfThp3cSAEaK47MwEHKxYoA8ZHsQSlvH+p3nTGhDxfuiPLGZQLGIK/kbM
	a4gEBQvgZbT+P2V1an00at4myA0zyJmiym/FH6LhUVCeKmgF0FC6nmx/3712kjWCJjrzBXRFBAV
	Oi9TpgllyND1eiYKhD8gYzXmULhWiowAv4DWfZPfbEPHPP1sA1qf0suwEw4Jcfb2XJ92W4LhADu
	JpNJ14K0XiMQ
X-Received: by 2002:aa7:c513:0:b0:6b7:f00e:5e56 with SMTP id 4fb4d7f45d1cf-6ba37c788f3mr15878175a12.1.1795912251536;
        Sat, 28 Nov 2026 16:30:51 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb1ca4ff7bsm5891713a12.8.2026.11.28.16.30.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:30:50 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Jose Ignacio Tornos Martinez <jtornosm@redhat.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Felix Fietkau <nbd@nbd.name>,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	miaoqing.pan@oss.qualcomm.com,
	mr.nuke.me@gmail.com,
	rosenp@gmail.com,
	quic_vnaralas@quicinc.com,
	yaojiale02@163.com
Subject: [PATCH ath-next v2 9/9] wifi: ath11k: count the segments of a TX batch without an atomic
Date: Sun, 29 Nov 2026 01:30:35 +0100
Message-ID: <20261129003035.214349-10-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129003035.214349-1-julius@bairaktaris.de>
References: <20261129003035.214349-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_163053_543522_A6513C2F 
X-CRM114-Status: GOOD (  16.02  )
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

A batch the TCL segments from extension descriptors holds one reference of
its skb per segment, taken with refcount_add() when it is sent, and each
segment's completion drops one with skb_unref() in
ath11k_dp_tx_buf_put_id(). That is an atomic on the skb's reference count
line, which nothing else of the completion reads: in a profile of routed
downlink at 900 Mbit/s (IPQ8074, one run) the instruction after it takes
0.44 % of all samples.

Count the outstanding segments in the frame's control block instead, whose
line the completion of the segment reads anyway. The send sets the count
before the first descriptor is on the ring, with the frame held only by
the driver (its reference count is 1 there), and every release of an id of
the batch decrements it: the completion handler and the firmware release
paths under the id lock, and the teardown, which runs alone. The send's
failure path gives its ids back before any count exists, as it gave them
back before any reference was taken. The release that takes the count to
zero returns the frame, as skb_unref() did for the last reference, so the
frames of a batch complete and are freed in the same order as before.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: no change.

 drivers/net/wireless/ath/ath11k/core.h  |  5 +++++
 drivers/net/wireless/ath/ath11k/dp_tx.c | 17 +++++++++++------
 2 files changed, 16 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index cd59f79f698d5..20fec1cff4436 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -130,6 +130,11 @@ struct ath11k_skb_cb {
 	 */
 	u8 tso_try;
 	u8 tso_bad;
+	/*
+	 * Of a batch whose segments are counted here instead of in the skb's
+	 * reference count: the segments whose completion is still to come
+	 */
+	u8 tso_left;
 } __packed;
 
 struct ath11k_skb_rxcb {
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 614ca9389299e..4fe01d1e6227b 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -245,7 +245,7 @@ struct sk_buff *ath11k_dp_tx_buf_put_id(struct ath11k_base *ab,
 		ath11k_dp_tx_tso_unmap(ab->dev, map);
 		tx_ring->ext_free[tx_ring->ext_num_free++] = id;
 
-		if (!skb_unref(skb)) {
+		if (--ATH11K_SKB_CB(skb)->tso_left) {
 			*more = true;
 			return NULL;
 		}
@@ -701,9 +701,9 @@ static void ath11k_dp_tx_ext_unpad(struct sk_buff *skb, unsigned int len,
  * its segments, and the payload in the fragments. A TCP batch has one
  * descriptor for each of its segments, which also gives the segment's IP
  * length, IP ID, TCP sequence number and flags for the TCL to write into the
- * headers; every segment holds a reference on the batch, and the completion
- * of the last one reports the batch to mac80211. A frame with fragments has
- * one descriptor, and is a batch of one segment.
+ * headers; every segment holds a share of the batch's segment count, and the
+ * completion of the last one reports the batch to mac80211. A frame with
+ * fragments has one descriptor, and is a batch of one segment.
  *
  * Returns -EAGAIN, with the frame untouched, for one the TCL cannot take
  * whole. The ids, extension descriptors and ring entries of all segments are
@@ -892,7 +892,12 @@ static int ath11k_dp_tx_ext(struct ath11k *ar, struct ath11k_vif *arvif,
 	skb_cb->ar = ar;
 	skb_cb->tso_try = 0;
 	skb_cb->tso_bad = 0;
-	refcount_add(n - 1, &skb->users);
+	/*
+	 * Each segment's completion gives back one share of the frame,
+	 * counted in the control block under the id lock every release of an
+	 * id holds.
+	 */
+	skb_cb->tso_left = n;
 
 	ti.encap_type = HAL_TCL_ENCAP_TYPE_ETHERNET;
 	ti.meta_data_flags = arvif->tcl_metadata;
@@ -961,7 +966,7 @@ static int ath11k_dp_tx_ext(struct ath11k *ar, struct ath11k_vif *arvif,
 		ath11k_dp_tx_ext_unpad(skb, hdr_len, pad);
 	spin_lock_bh(&tx_ring->tx_idr_lock);
 	for (j = n; j--;) {
-		/* no reference was taken yet: release the id only */
+		/* no segment was counted yet: release the id only */
 		tx_ring->bufs[ids[j]] = NULL;
 		tx_ring->ext_free[tx_ring->ext_num_free++] = ids[j];
 	}
-- 
2.53.0


