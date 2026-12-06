Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA04B606A684
	for <ath11k@archiver.kernel.org>; Sun,  6 Dec 2026 16:44:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gBPfo/+x;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=MRLRS/br
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XfU8dFic2DJ9EnNcg8hzqIEtVU2BeGmroElxin3iNiA=; b=gBPfo/+xzxIu0B
	w7QGn123MVDl43jTNTviTRR+cq6+/1RxeumMM/51yjP4LsMY71wr6sZB8N+RUMpcuGaTIUCmZsoWk
	LTAkIQcHLn39M7odVTnGsyHWRqDK7TxxwYJVmU9tgb649E2t/Nf4oH5kOt8x1M84Op0mHBrWe+ZOA
	SDGz7hmV41ciUyN2IesawAsSEfvoY87JMZE3KG/wEwENsFSt1ScHWAXzoYZvf6v0W483Lcly0CKRE
	5zTqGQZ7ELGcOB6UJ03Lf9pZJQQD4bNGGQGdcml8uTKeQjrvIN6msRlZN3RHWzTYKngDZzKePnfVR
	gMSwyETcU0gUltucgldA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLy-00000003mJS-1mYO;
	Sun, 06 Dec 2026 16:44:46 +0000
Received: from mail-ed1-x52e.google.com ([2a00:1450:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLn-00000003lmM-0K7F
	for ath11k@lists.infradead.org;
	Sun, 06 Dec 2026 16:44:39 +0000
Received: by mail-ed1-x52e.google.com with SMTP id 4fb4d7f45d1cf-6a642495d81so3299816a12.2
        for <ath11k@lists.infradead.org>; Sun, 06 Dec 2026 08:44:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796575473; x=1797180273; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XfU8dFic2DJ9EnNcg8hzqIEtVU2BeGmroElxin3iNiA=;
        b=MRLRS/brI8j1DaoIKIE77Z/jSEy391ukhrY2RgCpIbMRjLhewY+Ixk2ZqQX148Vs1/
         PL2ZVhc6KZJJORybkTgXe5xwU5PEbxC6KMwOKw5IeB6iRVYYF2qQRde7nn3WQIkRP5Bb
         gs5HmzlMACbt4saaduAJXl5aXeFLV59qOpWu5nayAkmqSytYfBZ/be534j3YyXMsDlpv
         aSyAv2zgqIynIjIBTwUJlPSomiMOGQlSLpnwT9lDrM3KNWOb0FI8buRQGnVMxPgMTFj1
         gyAe/6GHHeYNfaMVand8wiT/QOWXZUM/wgZNz2q1R5dG8+kEodJvJVAnlVfGInu0OcQR
         lZ3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575473; x=1797180273;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XfU8dFic2DJ9EnNcg8hzqIEtVU2BeGmroElxin3iNiA=;
        b=fbhN1eq5NMCd7Xgd+t1VA4LQiLy8NY4YsjAZd5MJnWj90ADt9ZoqnIv9Om72O10A4/
         4X8ZFfVVtMMRiJELd7PzbMVM54779mPDDniRD6hR9UNvR8yKBmMLOisVfKYkvzadtL86
         +AusxqhnkkYpagfyIQarTH7cREM2TD21tIELlKLBOGWU6MPvvvk3p5qhbN5I3hf5nhhS
         ddgx/O15LWyn0QKzqEr3Lwk3yEoob8QdaAoo+mgt+gRwj6IFEW8i2dxogWiZvlHm6Ofc
         KE3D8RuhqJsmJOUBFY5wZWiAlbPs4bMXC5LWdiuI8VMqrvKPLZY8fjVsPAXvJWSZY85w
         pjxg==
X-Forwarded-Encrypted: i=1; AL+hErGKnWYelSMqmUriQqgQIeNIOwt2KfZ3T0gVGLd1O5CwQ7l2SQvkjJAIeRSTEPxXLwRZ6KAXyD4=@lists.infradead.org
X-Gm-Message-State: AB4q+uEgMfK/cWvqOJudYM1iFctJnliGa7RoRcJRWD9C1vAWPGAGB5Q+
	98uFfVLlnu0dPX2MBx3/1Ns8RKGTUPwMCOu657rnMH0qEK9S+5bwBCmNhIrplJkaMQ==
X-Gm-Gg: AZFdTZcSHaCZx7WFllfaC1kRI2dRYHTj4cct8XJPL4o40TfJeuzelukHd1tlKpsmqt4
	cXJ2LmySqx22mgXW/tQJgVsRwgv1Eyu2EgS7gXsGd7wbPrf6YPP+iPHwF9Ao9JDYHCAuLWvmb/t
	IPCxfdkYRBIZVwNo1mrYrYFBPoBmSqPgCfvphEmxDWikQ80f44O5hwOOhJgFOsWgv5o8zxyVDbt
	SQW2ImJOh6JgPAnghdu4HeqdQAvNp/7g91IMMPw3VimCBnq5Za6I/E94kC89l+ft5AQFF+SYDAq
	9nMpdzHAUNhoaXRmvKhVoliP/vjUunDBU6Lynay1zMTQ4XimwdI1tN/vWqzp20+qAMdTTfkjNmh
	zW4pcjUds6+v11PwZKmUESPQd8nnmlBVMn4U2kp8WEFvBT0Cql448ml5QJGRHXD0ibI2nnkacke
	L/Fv+cEEAow71ux89+Gv5V7ki2eAsMCpbVW+PlHBHGVbCkwdCRdq8OV2wjVqYHMDQQMx4P/r1eo
	3lFKAZy0HZ3mROGtrLgfrPExvS+BZ2YpnyVjiyRONqFb9veQLiNCIHAtLsX/NDvcLc/Dsn72s9N
	6ucJWHxz2ur3qLZeSYc209TGt8EZEvHQEE8teuzfF4XGlKJ/yMWNs7zwhofZCQDbR7WT/DHc+yp
	EAUcqJmExzEjEi8KNSdAwNBGDe6B3z1XxRElC0jl8VZ+MmHH1VO6btVwg8mLFhhcpVqNXiBVRXx
	0toTc28wXL6zsznD1ACfdAUMLbvEVaFK76v8e4dvKqMFCujZp3oli8htiFVbwp9+NOhc6bQBVbu
	t2DxpiRKT4iBvN7zmJZSH/7lGvixgOBAdDD7ugBx2zBCquk/RFLMYiKEuq6VYHwbBT38WAiXEZl
	hnLt1gq85ie8Jt/qzh9mwY6DZdSfVjEEfXUNiSc1yXs=
X-Received: by 2002:a05:6402:234b:b0:6bc:df72:a575 with SMTP id 4fb4d7f45d1cf-6bcdf72b008mr2337438a12.12.1796575472934;
        Sun, 06 Dec 2026 08:44:32 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm2708639a12.24.2026.12.06.08.44.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:32 -0800 (PST)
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
Subject: [PATCH ath-next v4 12/14] wifi: ath11k: copy the peer address for the RX debug message
Date: Sun,  6 Dec 2026 17:44:10 +0100
Message-ID: <20261206164412.2654357-13-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206164412.2654357-1-julius@bairaktaris.de>
References: <20261206164412.2654357-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_084435_310935_7ACED134 
X-CRM114-Status: GOOD (  11.06  )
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

ath11k_dp_rx_deliver_msdu() looks up the peer of a frame under
base_lock, drops the lock and then prints peer->addr with ath11k_dbg().
ath11k_peer_unmap_event() frees the peer under base_lock, so on a peer
unmap at the same time the message reads freed memory. That takes
CONFIG_ATH11K_DEBUG and the DATA debug mask or the ath11k_log_dbg
tracepoint.

Copy the address while the lock is held, in builds that can print it.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index bf10f94d17f97..a593b52cf8643 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2568,6 +2568,8 @@ static void ath11k_dp_rx_deliver_msdu(struct ath11k *ar, struct napi_struct *nap
 	struct ieee80211_sta *pubsta = NULL;
 	struct ath11k_peer *peer;
 	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(msdu);
+	u8 peer_addr[ETH_ALEN];
+	const u8 *addr = NULL;
 	u8 decap = DP_RX_DECAP_TYPE_RAW;
 	bool is_mcbc = rxcb->is_mcbc;
 	bool is_eapol = rxcb->is_eapol;
@@ -2585,15 +2587,21 @@ static void ath11k_dp_rx_deliver_msdu(struct ath11k *ar, struct napi_struct *nap
 
 	spin_lock_bh(&ar->ab->base_lock);
 	peer = ath11k_dp_rx_h_find_peer(ar->ab, msdu);
-	if (peer && peer->sta)
+	if (peer) {
 		pubsta = peer->sta;
+		/* the peer may be freed once base_lock is dropped */
+		if (IS_ENABLED(CONFIG_ATH11K_DEBUG)) {
+			memcpy(peer_addr, peer->addr, ETH_ALEN);
+			addr = peer_addr;
+		}
+	}
 	spin_unlock_bh(&ar->ab->base_lock);
 
 	ath11k_dbg(ar->ab, ATH11K_DBG_DATA,
 		   "rx skb %p len %u peer %pM %d %s sn %u %s%s%s%s%s%s%s %srate_idx %u vht_nss %u freq %u band %u flag 0x%x fcs-err %i mic-err %i amsdu-more %i\n",
 		   msdu,
 		   msdu->len,
-		   peer ? peer->addr : NULL,
+		   addr,
 		   rxcb->tid,
 		   is_mcbc ? "mcast" : "ucast",
 		   rxcb->seq_no,
-- 
2.53.0


