Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB7E9606A332
	for <ath11k@archiver.kernel.org>; Sun, 29 Nov 2026 00:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F+UNa9Vz;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=KX1fZlet
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AYdYmxR+bGS0Ju24jf7nOBGNLEVw+0tOxZ3DXtRDmeo=; b=F+UNa9Vzw4tzb9
	flI4YzgbHR3kmypYbB+0DjHEzqWOPNc/ASLbvf2DFxiVoQLOqUd4s2DtJ2Y7/CcFIKspbjCUc3LmI
	4F4HKzkqUR+uF5LyuHMo/swZbwmkPflPiV9LAK3p2RGlEIgL8xmqEyvK8M/4Fmqf1cDOpxweVgGDH
	HnyfVMengzZadmSrKKc/7sT4YXXu4cMXY7zrdOn3mj08pw/ckc81PpESuDwLcSx8CtrLNEczoccYq
	SEVwb4EKOtYSymC4uAGWWbjG3zGKrGsFBR7fOq5pZgN0Yn/Zkm+U6hDQVbNQlfNHH3jTCzptQnrXV
	UC52VgFnuRaXiV0yqzCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXSog-00000001NQC-2Jru;
	Sun, 29 Nov 2026 00:30:54 +0000
Received: from mail-ed1-x52c.google.com ([2a00:1450:4864:20::52c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXSob-00000001NHR-30Yo
	for ath11k@lists.infradead.org;
	Sun, 29 Nov 2026 00:30:51 +0000
Received: by mail-ed1-x52c.google.com with SMTP id 4fb4d7f45d1cf-6b88bc47e23so11966403a12.2
        for <ath11k@lists.infradead.org>; Sat, 28 Nov 2026 16:30:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795912248; x=1796517048; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AYdYmxR+bGS0Ju24jf7nOBGNLEVw+0tOxZ3DXtRDmeo=;
        b=KX1fZletCh8LJ6kVperULAtNlqhPHjG5VncfnInbsqbknuAAQ8oq/LCM6ZBTVXvvYW
         b/O7HR8/rnFg8lOFnRjJNsDE2asQSsiECowDu2ximXzcNZRN3EjlKGioH7fZ3pM8tQGc
         WYq9CC/DJhRXTVXgyJVRTRzWKw7iqhoNVA4uJLZowe7csJCssOURzlc9gK2aZbC4dexh
         4WBn/R1D8FghCjAjUuyMikNWpQUdk+sHXAYG0c1QH8HK2z5muxpzhR9oSLCDoh9BEVVD
         5zvKuc8KBPZdUlolYMbwTs0yCeoYPLohMuv8f3Je8P8DhjYqoN0kPyGmaJmV5vhZQAzw
         WOlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795912248; x=1796517048;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AYdYmxR+bGS0Ju24jf7nOBGNLEVw+0tOxZ3DXtRDmeo=;
        b=h8oZovrfZJGQCQdlWzq/csiwlN570pf3WstfNlsN6/0beUVBxhW5WrbOWUttj5a1hr
         YyCbZbdz1TlhDyzULMRzlOxAbLDUYvvHi5pqR8DtzgRlUdFYGUtcnWdDQKG84WvttZCJ
         j9bvtu1F2B4Oa+1KiANOTkHZjldAw5egb6sQzyXHDxAw1bVLmChbPh2XLzdZ6ZMDoGzB
         v+/ExLzAOdjX5GijKDRt0mOP69NFO3FP4f5nqBZv5Tl+DIE3se1WT/GSxA1RhUnAWsJO
         gxNtBPAZWK2cYNYCCQV3I7/Fp3nHWWgzgUp6YCBt1wHL2v5+QZlXgOnMvrPrwfd2NPrn
         8BsA==
X-Forwarded-Encrypted: i=1; AL+hErEZcJWTj6tprQd9wZ8ipq9wtm9t0MKtFhr/L4UF8cT6zHO9m9SA2I6CIq313mPjNQBvSmXGQ3M=@lists.infradead.org
X-Gm-Message-State: APuU4Z/5+O1GViWLR6XTLGZA/y1KeWS5T0pA0s2ZcyA8/hrGHTesLel1
	e7g1TPl9h59xcxoaY1HgkS5YyOHcV/0YzI5Xlttzo0qxavL01+nkVFSvK0a+1KmNTg==
X-Gm-Gg: AZFdTZfuyrXY+vxJwOZT6qvIkwDB3QZoHLC+QU6JiGFz/7nd/OS5xLcZYGJQ5gCoLwa
	8ArJWFHnznd50tjTn5rpWQEFVwFR0SreDaHDAWE3XrbGAgCFJ2ZwY1Px2SWuoruq1wHAb/mEJk9
	sEolm936SPQehxAMSIxeidZAeuwKCeQ2yGXx/99ogNJK0Wdtp9BANC7x+OXLRsQJ/M6jNQ6Db85
	iqVGbVASzzktDdNA1Mqqytj1+jDgs9jkoSxx2374Ubc9zqFVJ1k6Wi/+NXTWFSvDTtvHGrWgXFp
	CRMByzh+2Ti4PvQ9+aboZP4Gj4lexNZvUyG/OVPxvpXLz8epCEv9soZGm73/gRsg+Y5CHH5X0Tq
	nAD41Wd4TUMJpNDO5yA+eC/1Tdr8qB+nHWTtj1c5BL/zK8xrR5IUtdM1vtyuWOcK4REyJO9AM2P
	HspLWDZDk/tHg+l1c2V6WVbc4cCtTfPBEE5d53ov4mpVRKiOJZQOp2nQIDvvoRDZ71vwBDEbbcx
	6UIYBJVMmqEoxRkejl7FmSzkPIS4ENvJk2aN//7jwixcfTdyTNOr2k642qQ33+0FmeDjaLgtZyM
	u+0yqIPGsXA1s4ePZ0/ZoIDR58MHNslBah3vTjcQNtNvwUBu9grJouJk8z8SkjHtwHzu5LZfYoL
	U5mXyQ1r5KCsmZhQu2rj6tU3QIwf8f7RSP364xZ3q70sYuUaoXVWWGGcpr9qQ33EakHbRx+kPB7
	ePLHtIrzLHs+iRn5U7HVvG0eK0u2nJORdCRnhF0ffYKfmJqq+R8zKzBxZmxOZ6M2JODGJkDREnF
	ElGEgcHoKr00HRUdUL1oW9EGZD/oH1CbJdm/BdiojKCvlrhOWH+XGrrlp45bp6HEfK+jCrDMqat
	pqltnAsR2VDX
X-Received: by 2002:aa7:c690:0:b0:6b5:9849:e335 with SMTP id 4fb4d7f45d1cf-6ba37c7c3b2mr15831814a12.1.1795912247771;
        Sat, 28 Nov 2026 16:30:47 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb1ca4ff7bsm5891713a12.8.2026.11.28.16.30.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:30:46 -0800 (PST)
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
Subject: [PATCH ath-next v2 7/9] wifi: ath11k: take TCP batches as long as GRO builds them
Date: Sun, 29 Nov 2026 01:30:33 +0100
Message-ID: <20261129003035.214349-8-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129003035.214349-1-julius@bairaktaris.de>
References: <20261129003035.214349-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_163049_776680_220DDC8D 
X-CRM114-Status: GOOD (  12.35  )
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

The netdevs offer ATH11K_DP_TX_TSO_MAX_SEGS (16) as their gso_max_segs,
but a bridge or router hands them what GRO built on the ingress port: up
to 64 KB (the default gro_max_size), and for a frame list up to 64
segments, where tcp_gro_receive() ends it. At an MSS of 1448 that is 45
segments. gso_features_check() clears the GSO features of every frame
with more segments than gso_max_segs, so validate_xmit_skb() cut each
such batch into one frame per segment before mac80211, and forwarded TCP
downlink reached the TCL one segment at a time under load, when GRO
batches are longest.

The 16 is no limit of the TCL: each segment of a batch is a ring entry and
an MSDU extension descriptor of its own, and a ring has 2048 descriptors.
Raise the bound to 64. The transmit loop then takes a frame while 64 of
the 512 TCL ring entries are free, and a batch keeps 256 bytes of ids and
descriptor slots on the stack. A batch whose airtime does not fit the
estimate is still cut by mac80211 before it is queued.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: no change.

 drivers/net/wireless/ath/ath11k/dp.h | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp.h b/drivers/net/wireless/ath/ath11k/dp.h
index a923ba792e4b3..1bdf2f564dac8 100644
--- a/drivers/net/wireless/ath/ath11k/dp.h
+++ b/drivers/net/wireless/ath/ath11k/dp.h
@@ -81,10 +81,13 @@ struct dp_rxdma_ring {
 #define ATH11K_TX_COMPL_NEXT(x)	(((x) + 1) % DP_TX_COMP_RING_SIZE)
 
 /*
- * The most segments of a TCP batch the TCL takes whole, and the payload
- * pieces of one segment past the headers
+ * The most segments of a TCP batch the TCL takes whole: each segment is a
+ * ring entry and an extension descriptor of its own, so the bound is what the
+ * stack builds, the 64 segments at which TCP GRO ends a frame list aggregate
+ * and more than the 64 KB of any other GRO aggregate hold at an MSS of 1024
+ * or more.
  */
-#define ATH11K_DP_TX_TSO_MAX_SEGS	16
+#define ATH11K_DP_TX_TSO_MAX_SEGS	64
 #define ATH11K_DP_TX_NO_EXT		0xffff
 
 struct ath11k_dp_tx_ext_map {
-- 
2.53.0


