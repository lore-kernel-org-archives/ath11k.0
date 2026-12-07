Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8447606A332
	for <ath11k@archiver.kernel.org>; Mon,  7 Dec 2026 03:02:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y8kiqnDd;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=xz5kuHOD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HPeJfaOrNMp03txUMgdWGY0jG9HPRAzHMxfNHbLW/mc=; b=y8kiqnDd5a7fm6
	d31ZnMBUKVTfFR4rgHvvZ5UH6/fsTKyG9QZJo9kC7oGdXlhrti1yuc+aBosLwp5R1ZaqwoDoxuQuc
	KifB4NC2ky7FetP0Icl2aT0HpjN9pFMyboidu0RxzIW6umqpVByDAALma7JXqHlltgCU+zhUlzOed
	atB/tQfYNdNuZa7EnfmXmiIvqoNiWn8bzGW3tNdNfi2lgI8J0vCzkXPxrW1WqH0yxAgjh/tJbDNI0
	Dwhea7juQxKAEEt0+ymSExhfFI2vdz09LYWBvwn15TaDdYqGABZ6D3MdKu4BIbDtWmp/4EQl5FJmg
	kXBWT0DMOUeouH2SblaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOzu-00000004UtN-1ksJ;
	Mon, 07 Dec 2026 03:02:38 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOzq-00000004Ukd-1bwS
	for ath11k@lists.infradead.org;
	Mon, 07 Dec 2026 03:02:36 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so229408666b.1
        for <ath11k@lists.infradead.org>; Sun, 06 Dec 2026 19:02:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796612552; x=1797217352; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HPeJfaOrNMp03txUMgdWGY0jG9HPRAzHMxfNHbLW/mc=;
        b=xz5kuHODeqqlJ8VhMH84CMhuBPt5qA9IFYBwc7J8CXkHYAHhqkvmIGCL0Gxwh2p3oV
         7ZNUy8i9vwxJmlqwpPVI6TZted3WHlQIp0+V40Uq7U+nlmLHm2IAR1VbYdLEkvnNMpOn
         gAOPpAn8/5Aj0q0Gk2xOS2LD/8cFcSUOyjDq5PiZaJOcObLablxElNapHTIS1qyhtsgH
         1G5o9cvyDYgky1jWRtfXwx5+JljJmHIbeWI/QIj26dfUIuWUU9mKO2NTdIfHgYQb7J0K
         OQD4JI0bqQaIVxTHxl8uRUKJFMPEFzZ2F98TxzbFL+xnz0/MID9/4om5f9nFGb8g/kFJ
         oleQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612552; x=1797217352;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HPeJfaOrNMp03txUMgdWGY0jG9HPRAzHMxfNHbLW/mc=;
        b=mP9OAzrB+21M8Z9Bj0LSMlE5iUHMMFGmAcGZ8/LOWDtNINdxssRAuGPSVPkusztlgX
         /zcnbzGy2GVFyvBWj+sZAt0lsR0roi8IIGatMkyhumSYnLRok4FFZWYQSmJ5MARUg82V
         /WJFphxmVLV9PI048p86tUIzt7oqN4JK0DnpH4OUwYcj0cQULoKZaOMWgxdmxOwJaIbA
         U9jp/T/OnbWxTxA2sOLOJfj/SBE/NXZCToH5w2MVrNI1f29UzPTfkRcOYPPGN3fo+PXL
         B6bO9dvCypkU/BrvaXbH4EyQZSgaqG4pe3JB65tAOOPzD2Ac/0oJJP0Rs1Q1gEKAw+yE
         W8JA==
X-Forwarded-Encrypted: i=1; AL+hErEzxCWbwHisqUpyEVwVSzxa2jrzU6PGO2jGUS0xWqOTI8VurdQ9zWcHiPUJL8Zs4ZukqgqHjAc=@lists.infradead.org
X-Gm-Message-State: APuU4Z8uoC7w5F0UJMN8lvLoK55uZqNChw2QrJcN9OCVmLuVeVD08J1q
	Nzg1r4UKZfHq8ktVi9O5j2eRHbJKmuJ4HwPqxADGt+ckiA3BuY3tW3d8zrDgR9LhlQ==
X-Gm-Gg: AZFdTZd0IIBXNfuD8l5JDV7r3nRoUw4/6kdRlWsuVKF0QpDa6h/UrN8OSy1BwpTKDcj
	JV5S2J5ZkASqdXKAoc+zf6+BVH4sO1+fT9Ae5iMjVveAb7ujFbBZqgi0++6NIbV4mln2TpRCODS
	yQN2SQ+5+sasgNtLQvoBmlvFq6zjzV/o76LenxytpGKpefbmzdU1qn6sMiKKrDXpROKJ9ZS6XIK
	z7dpS2QXRy9R7KOLGAP8fnIXDLBGhSy3aqvH/2EZ4ijR+QoMeFbj1KDQHIQ9xW59TdItu8Vt/cA
	por4IsW95GW/Mag6zlP0JQ7Osy4HgnYKOVPbB2GuZa2kFXpGcDBqDB9yniUbLMap9NwasFpndMn
	5vyDdkiRObnLGcby8FoRMDGtFrtExAMiA8Szh+AuM74tCeDabqrDNXiAmr0tDtmOiHdiKygaN1n
	KMDhipchoj9qWgM4QEFetFrWozScifSeP8pL2J6LecjwuGKpzYZKZoHyRVxwfbbiNHqQIVm5bUL
	+uAmhkegl0rTRALQgTSe/WO717P02PbNym7KAJ4XFt6esvFTwWsenoShQVga4Y3GEZ3c9Q5/zQc
	5A6Ql6ePNIp+6792lofbx5DgP8Cyy/5FhwCa4m/vK7tsD1NIogWgV7tNG5V4Or2hxKPjm/gxPho
	Oldo7J3GcSGB0HDY/Kbi4LQgtpu83OL23hbGOhyYyQi/8b2ZRKJgLgY9Ip9ZIyU3TbN4v78LxUP
	ohg3Gybs8ywW6exq5yw4IpnumbwFXn7nVAPyvcZTEQbFOTGOvDkRtB3tTFknkUzRGVWoW+v9zuB
	fYTa35BXIhzXUuH+kHOJbg152MXZnFEnwUO7YnBY241o5Fj5kj7AWOXmphxE2fOPNocbAhu03lp
	DKWz3VVhUKY=
X-Received: by 2002:a17:907:d16:b0:c55:4633:c219 with SMTP id a640c23a62f3a-c554633c38bmr260777566b.25.1796612552109;
        Sun, 06 Dec 2026 19:02:32 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.220.22])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64bf15sm386684666b.75.2026.12.06.19.02.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:02:31 -0800 (PST)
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
	yaojiale02@163.com
Subject: [PATCH ath-next v3 9/9] wifi: ath11k: count the segments of a TX batch without an atomic
Date: Mon,  7 Dec 2026 04:02:13 +0100
Message-ID: <20261207030213.849855-10-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207030213.849855-1-julius@bairaktaris.de>
References: <20261207030213.849855-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_190234_487888_BD8FE325 
X-CRM114-Status: GOOD (  15.86  )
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
v3: no change.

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


