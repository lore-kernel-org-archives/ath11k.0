Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D5060A5BE1
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 13:26:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jkD4url0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Wlm0yCvW;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aIqJdbTN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SMdXKCX4ysTsSF77J6Ne242j9xpksAwLcRPe8qZLbko=; b=jkD4url0qYxzHM
	Y7b4P7kNhO2RWy9x+Qeln0dZnTqLp1cL0hB58bSaDEINUdYUvorJYmm04DtSlUR0tKd+bU7fZ7yif
	su1UJIRFZbkDKCJHsXyUmHgk9M+oBsO7A+lF0XXQOBj4QDpFxSd+CGcGltLjiuktSjBtPsqGuDyBv
	wKBkliQIhidsGtymsMa7wSKpWMfj2wl61kUH0KdynoPZWOn/YTyTW4a8WUJvVOwu8/SoSfxe6OJM1
	/pgX407hurJ4pEgC7jL7hk2HbsYnOHAxaKy5xtNoO8XkNvJNLncLtIbJDuQPDkyvBRh8szEthCE+a
	WUQTK/RSQ7wcduLw3erQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMo-0000000DTkT-1Kgd;
	Wed, 23 Dec 2026 13:26:54 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMl-0000000DTbD-3Hno
	for ath11k@bombadil.infradead.org;
	Wed, 23 Dec 2026 13:26:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=SMdXKCX4ysTsSF77J6Ne242j9xpksAwLcRPe8qZLbko=; b=Wlm0yCvWLcLoDU81ablJcH/S3V
	AiSZwR1rJcXy5RZSF2uoIfPQW/BSrysjD0bEl9p9/g8ARZkD/Qt7czxU9pM7Cq7viQe3D7+QCUP15
	uF2jXHZydCCnY5Rgh6k11fXpGx9wvE4Uo7PVp9Og0tjshMgU/HTJPYuuzcjeftfE77SInJ7E4sDMf
	rBGFRoqyAjLzVy4wCeUAi563dnGfW6dPI/Kdkty0L0d5B0ULRKmC8JKVqMeV9T5AyyMI2jsiWwXWP
	Zsa4Bsj5StuckFZsTbgPM65+Kjto9k72pHYnOyMvs5s+8bYHrSDZBOEkxMgnLlHxX3R1WqhRb9yzu
	vg8GUhEA==;
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMi-0000000CHjI-2iP7
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 13:26:50 +0000
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c5235be7be9so235229066b.2
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 05:26:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032407; x=1798637207; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SMdXKCX4ysTsSF77J6Ne242j9xpksAwLcRPe8qZLbko=;
        b=aIqJdbTNoOxxUA/d++YRZs6hjGQqjuefkr57JxhBb+SC02r8r9oC+Y2lmitiKchxer
         befFSVj4oUNfaYsox9c7ULpEiybE+Nl7xDyW913vnpeDNbrSPVIOVbL4F+v/QzpfG0x2
         pKVweMnV8LdDOReO3Ua/gJmVzsjznpv+HTbx8lDp02cith8VrxGsuSs9GCe5r2B37z7b
         dVgkoQChDL8j4cBjztm2+g+IinJKqxkhiEKufMdSNOkC/St+GU2D5YkwKCpoeI+N1lAc
         QtwxZ0A8VT2wFGnPY4snzN0/08wVSUPlHQWLHDOhzFCkF9mlqH9IIdxs5DmqOo6woQhr
         LX4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032407; x=1798637207;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SMdXKCX4ysTsSF77J6Ne242j9xpksAwLcRPe8qZLbko=;
        b=joktX+HGdrnKW7EZpchNryam+xYGGplUme0o8XnIOakw5BIPVu09a5ANvo9RYGj8AE
         vdUVMd52gJZU4Zhun6JK+c+wzRraFS9qLWnv/4dVUCoMmLZ5hCDkVSfxkpGOdnybVTQD
         g0YBriddRqFbOkml4g1ySPiZMFwc+50t349AlabckCDIJVk5YQQQAZxNP/Qkl+phyZ+Z
         p/5ATtrYsoEnQZe6XQvgIwHBpDoaVcClk8Q8YGCPqrKArs/lGHwreFuN3gvS5Z3m9N1F
         nvDre+1+SKJZUpXuxNaeixPRsMweN/2Kap9I3GAs+TLXzuQQ4GMMaGAYpq+RiYih+cLt
         BV6Q==
X-Forwarded-Encrypted: i=1; AL+hErFnhfFBbcmgGv0xfKbOW9f4/UUZlP3tefr9u/829HUueGjAakt4u6G324uAcsp2Pd/x48WHZ/g=@lists.infradead.org
X-Gm-Message-State: AB4q+uHlMxC/RZPrRhpaXs3MGKpGS7Rw47LSW3sDUsIUxPNzETG+VFjq
	zADxpRNseGMgsidED8i+uLlXZnhpCn1K6LlT+0Qtc6olvZMS+9RfFIf9LUXeBegbcQ==
X-Gm-Gg: AZFdTZcHs5Yc/F2dtQlvD83J5ea9Zr4gIDzy6Zxb8S9xVIUNODJvohUcg5bENrM67br
	9h/mByT5AacZLg0Q88j1Rqowksb+Gdxh9NF/Hzdn16LEixXuISiQJmjuQn8bZ7dmaaBAuSoLbr5
	vLfMc3F5eQdM+bMi4p7JzVdOs3cr4l7VXCvoBKzH2N63WYiOglmQH0tQGagatRV5JVWfNRh8xAV
	u2QZTWWoI1NX6V+9FWlM9x/FAnC25yea3tjYjcvFbft9cVNGyHAVFER28GDi8o/8gZec+Ybrov6
	Z01nsYKNF/eV6VqqVpLwE9uX68mshhD1f2djLmqSFSR+MZeur1fWtjiNqqomYIh8gfROuVm0+qG
	VOJSCZOZjM2cBqo1En6YuumjteguHd7t1OM/88eU4VywHVfwZ71crTiFeyl9elSAV+GpNb4JX3b
	zG3M6cabpYBYFqjQtheHHug8QW4HqgUFZxvYzJscHXhd4Dw388TX3iZKajBF45QsJ1RKFSiYcqN
	RWk2LplIr8iMOLEAlKxOUFrxT/YeuxvlFDI0Q3G2VukDULfsTmMsU2SqyJOMXd91IToUBIrKokN
	NJsVoQ8RufVruYkj8bpZ0hpwiQYQwOOHMysrG/wpwlAuyoF3ugCRANU7T96qdNz68Mg8Hvv3eaw
	3gROcmFPNYYaWLssawyVxHnk+fvS3EAH6+sgIfHKwIUbyQ0TlpfYWFzyeBU1VQB+wpVIhay/vks
	OgyYPwxcj93uypMbENKMyGC4ZCazKyWSZw3DrAbO3jTFN5x0ka8pht8vPLVWjE0rlGfIaI5nWhe
	vcDlsds0mrHKM+ML6R+xp9c/+Bka3kKc51SUMwyqLzJpjgicI3B1AAVGDN/Fxq4LZ1bi4EhB+Ji
	cAz9VIkFZQl30KgS6v1BUzLkhKmbCXZMmc9BgOYs3HNjFl9nsl+E4fA=
X-Received: by 2002:a17:907:9614:b0:c54:e209:58bd with SMTP id a640c23a62f3a-c59ea963c94mr427069766b.48.1798032407433;
        Wed, 23 Dec 2026 05:26:47 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:46 -0800 (PST)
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
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Reshma Immaculate Rajkumar <reshma.rajkumar@oss.qualcomm.com>,
	Giuseppe Piscitelli <ooonea@gmail.com>
Subject: [PATCH ath-next v2 09/14] wifi: ath11k: keep a peer the host has not deleted on a peer unmap
Date: Wed, 23 Dec 2026 14:26:28 +0100
Message-ID: <d457e579e4695e19f45e8be19e186a26493e087b.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_132648_967663_F82E9CD6 
X-CRM114-Status: GOOD (  21.44  )
X-Spam-Score: -0.2 (/)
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

ath11k_peer_unmap_event() frees whatever peer the firmware names in an
HTT PEER_UNMAP message, whether the host asked for its deletion or not.
A peer the host still uses is then freed while the peer id and address
hash tables return it, and while its RX reorder queues and fragment
timers are set up.

The hash tables do not tell which peers the host still uses: when a
station moves to the other band, ath11k_peer_create() takes the old peer
out of them, and it stays in use until the host deletes it later.
Mark a peer as in use from its creation by the host until
__ath11k_peer_delete() asks the firmware to delete it, and let an unmap
event free only a peer that is not in use. A peer the firmware created
on its own is never marked and is freed as before.

No firmware is known to unmap a peer the host has not deleted.

Fixes: 7b0c70d92a43 ("ath11k: Add peer rhash table support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/peer.c | 27 ++++++++++++++------------
 drivers/net/wireless/ath/ath11k/peer.h |  5 +++++
 2 files changed, 20 insertions(+), 12 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/peer.c b/drivers/net/wireless/ath/ath11k/peer.c
index b30a90698544d..22bdb5c428898 100644
--- a/drivers/net/wireless/ath/ath11k/peer.c
+++ b/drivers/net/wireless/ath/ath11k/peer.c
@@ -8,15 +8,15 @@
 #include "peer.h"
 #include "debug.h"
 
-static struct ath11k_peer *ath11k_peer_find_list_by_id(struct ath11k_base *ab,
-						       int peer_id)
+static struct ath11k_peer *ath11k_peer_find_unused_by_id(struct ath11k_base *ab,
+							 int peer_id)
 {
 	struct ath11k_peer *peer;
 
 	lockdep_assert_held(&ab->base_lock);
 
 	list_for_each_entry(peer, &ab->peers, list) {
-		if (peer->peer_id != peer_id)
+		if (peer->peer_id != peer_id || peer->in_use)
 			continue;
 
 		return peer;
@@ -99,9 +99,9 @@ void ath11k_peer_unmap_event(struct ath11k_base *ab, u16 peer_id)
 
 	spin_lock_bh(&ab->base_lock);
 
-	peer = ath11k_peer_find_list_by_id(ab, peer_id);
+	peer = ath11k_peer_find_unused_by_id(ab, peer_id);
 	if (!peer) {
-		ath11k_warn(ab, "peer-unmap-event: unknown peer id %d\n",
+		ath11k_warn(ab, "peer-unmap-event: unknown or in use peer id %d\n",
 			    peer_id);
 		goto exit;
 	}
@@ -307,15 +307,15 @@ static int __ath11k_peer_delete(struct ath11k *ar, u32 vdev_id, const u8 *addr)
 	 * have 2 peer with the same addr assigned to different
 	 * vdev_id. Make sure we are deleting the correct peer.
 	 */
-	if (peer && peer->vdev_id == vdev_id)
+	if (peer && peer->vdev_id == vdev_id) {
 		ath11k_peer_rhash_delete(ab, peer);
-
-	/* Fallback to peer list search if the correct peer can't be found.
-	 * Skip the deletion of the peer from the rhash since it has already
-	 * been deleted in peer add.
-	 */
-	if (!peer)
+	} else {
+		/* Fallback to peer list search if the correct peer can't be
+		 * found. Skip the deletion of the peer from the rhash since
+		 * it has already been deleted in peer add.
+		 */
 		peer = ath11k_peer_find(ab, vdev_id, addr);
+	}
 
 	if (!peer) {
 		spin_unlock_bh(&ab->base_lock);
@@ -327,6 +327,8 @@ static int __ath11k_peer_delete(struct ath11k *ar, u32 vdev_id, const u8 *addr)
 		return -EINVAL;
 	}
 
+	peer->in_use = false;
+
 	spin_unlock_bh(&ab->base_lock);
 	mutex_unlock(&ab->tbl_mtx_lock);
 
@@ -434,6 +436,7 @@ int ath11k_peer_create(struct ath11k *ar, struct ath11k_vif *arvif,
 		goto cleanup;
 	}
 
+	peer->in_use = true;
 	peer->pdev_idx = ar->pdev_idx;
 	peer->sta = sta;
 
diff --git a/drivers/net/wireless/ath/ath11k/peer.h b/drivers/net/wireless/ath/ath11k/peer.h
index 20c68ef523017..be2c703efb129 100644
--- a/drivers/net/wireless/ath/ath11k/peer.h
+++ b/drivers/net/wireless/ath/ath11k/peer.h
@@ -35,6 +35,11 @@ struct ath11k_peer {
 	u16 sec_type_grp;
 	bool is_authorized;
 	bool dp_setup_done;
+
+	/* The host created this peer and has not started to delete it.
+	 * Protected by ab->base_lock.
+	 */
+	bool in_use;
 };
 
 void ath11k_peer_unmap_event(struct ath11k_base *ab, u16 peer_id);
-- 
2.53.0


