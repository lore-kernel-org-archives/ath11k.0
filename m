Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC4C2606A689
	for <ath11k@archiver.kernel.org>; Fri, 18 Dec 2026 11:53:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DgaU+VM8;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=VuPDXwvj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UdA/9694nVKiwj7l5bgNymPTOPeQ9tP/C55dJHC5HDo=; b=DgaU+VM8sUA0I8
	bXirSo6ItbI+EXvz81C5iHXs2ZrDjroqQgG7TvSG9mOsJXBrelz4KH84vKl4bwYEqlxBNqInyTo9w
	UNqw5T3/t+FsiGtQKG/MQCepqfptZhJJvBpwKFw895IOxy9LPPyQdQjLZxVVREysNHhduyPXdM9u6
	qP3dZi9JTa5FrYHrDlD7NuXWP0HTLwDOhmIlKjWUmeLIh4FBYPGCImFGJr4mTCc/3i71ieiPINmBn
	AaQOH/s+HtICV/EFaexLDu5zTGZRrtiqOD4kcQNkv5q5+Kwolr6Ja5aCeyBiLHwyWkLqTZbtfHkXM
	fHpZbfKuxZoex/9C0KTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWWF-00000002Gwt-0qJX;
	Fri, 18 Dec 2026 11:53:03 +0000
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWWB-00000002GlS-0bNx
	for ath11k@lists.infradead.org;
	Fri, 18 Dec 2026 11:53:00 +0000
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c55ee895fc8so260586966b.0
        for <ath11k@lists.infradead.org>; Fri, 18 Dec 2026 03:52:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594777; x=1798199577; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UdA/9694nVKiwj7l5bgNymPTOPeQ9tP/C55dJHC5HDo=;
        b=VuPDXwvj+BNEV8c9tPc6Sp+R5APt5R5SA7xlpHYb2/lAo/inUZ4ynRVUH0OkB8bIP9
         qLG5VfiFEZj0pVnlrhHH89tH+8Maw/ptv61cRVpTKdzMcEkWq+wjHXNBAhh8isABer98
         nOyephrYrjus7HKNRQREVWlJTbpIWMw9NeLLFo+4EOCdKtBBwhOtwyR4M8xLpWJk5sPI
         7bdXpYZy/wyDzKpSrUFOrsLDEDCVeblx5Se5q4/CmfVxXwSV5fm4BnTL1aoV55rhUprm
         jDMrxw+fzSMZc1iRkCgo3/agtO1POCgsbjOOpuOk/AbozC2LQM2HffFgi2KJu41vHq6z
         FFIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594777; x=1798199577;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UdA/9694nVKiwj7l5bgNymPTOPeQ9tP/C55dJHC5HDo=;
        b=jIcWM7yvgiY48ZlvZnYdSikHbKe6CWR3F2ErUVaoBWoqyGL5lE21BDW4BQ9DKQkZii
         RTvCkDKYMykUVkLsi9+Lt6gHneEKXJhE217Ms0CQwUzFndj60DjDt6Gs5BdWiQ0lqIVd
         xY9cFWxu2p9MakIFewE418H3S5EFlhOl3Z+Z1yBbZ+u/64I8I7Oe/ZCwvKZXCoBzD6q+
         OfAqqM79Hvq6ZKN1HyceNlp9VR0N1DWuZVFFlP3sqHMwTSzKggXpRqoxJ9NFXN6CIVQN
         sSMtJoancwDh9Lf2lWaEJ/+ky+ZvwY4NeNbJoSepxe32L2xVLjyiF2J9UFXolR0gG6Aw
         Vgbw==
X-Forwarded-Encrypted: i=1; AL+hErFWVPLIsUZEUunBEMsP5WBNkixqZ3syYza5niOJg688RusAvNX3mUdnB0V7sqy2MbyuMOsymGg=@lists.infradead.org
X-Gm-Message-State: AB4q+uGIYK0NWlHlJGRsqI+HttblCL6BDXM7suyIh7SerjZVtLr8BFr9
	Rk5anedBoe8qnLuElf6ybN+fk+DgPzi3fse8RNPl9ATaAg6iq5M6hU1UUyA9FQAnRQ==
X-Gm-Gg: AZFdTZd7XVdUTJ/SZwRMVrwQXMEl/lqFO7m3Su9VbCjFF6go7HVtZOdMaMZ6MwBVy0J
	beVsocX4RcTaF7elOVzTX4WY6Lhy/TfOBP/ZNKx9HZRulirq7uKg5pk2rKIM2usez12hlkGpZc9
	3ItXVeGEBQNYORoPHY9SgNEOkk8SDBNrplMyaCDCug/nZ8mXhQQCA8MXlJOiSEBttzcR/I/NlGk
	oUpz82PXDQ62ULrM226kuyaoMdhql/oAX8dv/1z5XEikxeCepMQvEgB0JR8B72JcaDXMwX+oykO
	2MJWFtOBoYrBoVyoHoQUvcc7PVG0hUtAy5743kFJkPKBVGoSojSy3Zof2HL8z90BQv7ZMZL0xES
	puiwEw0EeIBwUunrkneJWMkfr0PYN3jYKQqGhc/eST19EU0vsXJl+fc0ruHAaVt05ENg5bPl8ci
	b/44Xg44J2RC4jCytgOzi1bBmKH4b/5UjHw/J/hIFANdhL8JmRqXiRvggFR9i8jZowIhbSIDB87
	yzIu+FR6L9LsZnwSHuB0A2myHpLUVrU5k/tot0awDMZST4ox87q9KUzeHAGlGktdnJIMIMv77Gn
	i/wujErv/x41gvFyudSgMNT1m3/nY0VuEWAXQu90HSAm1I/ZOBt4FoEkEtBVaerZDnN1i4IMCna
	D5GFeI3p8RjCFTp+WXRpXlNFqOS31/bnDr840hY9L6AHoYnlC8LZth53j2ICmSvhea36DB65g0k
	fEZ/PMkf02/ytbWJ487RkSKN9ykx/Xv+nDYICaMaAXLlPyh765b0uX9GU4rfWhxPhEJRUFxjxpc
	vjEXA/G3iFmaIHkIK8ZowDKgBpaFCPdM47QC3+wQ1Wy4VNHCe74K9waypyAg4OBX0/1f7AOXrr0
	Dxh/fP0uX2Ew1dg2u/pmk7nvhKm0mV9/cG8=
X-Received: by 2002:a17:907:2d87:b0:c55:90dd:4aa6 with SMTP id a640c23a62f3a-c56a327905amr340977766b.6.1797594777028;
        Fri, 18 Dec 2026 03:52:57 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm9857366b.37.2026.12.18.03.52.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:52:56 -0800 (PST)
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
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>
Subject: [PATCH ath-next 5/8] wifi: ath11k: clean up the data path of a station whose vdev start fails
Date: Fri, 18 Dec 2026 12:52:48 +0100
Message-ID: <20261218115251.1475297-6-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218115251.1475297-1-julius@bairaktaris.de>
References: <20261218115251.1475297-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_035259_218262_EEAD0F11 
X-CRM114-Status: GOOD (  10.79  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On chips with hw_params.vdev_start_delay (QCA6390, WCN6855, WCN6750,
QCA2066, QCA6698AQ), ath11k_mac_station_add() starts the vdev of a
non-AP interface after ath11k_dp_peer_setup(). When that start fails it
jumps to free_tx_stats and deletes the peer, but never calls
ath11k_dp_peer_cleanup(). The REO queue of every TID that
ath11k_dp_peer_setup() set up stays allocated and DMA mapped, and its
fragment timers stay set up, after ath11k_peer_unmap_event() has freed
the peer that holds them.

Clean up the data path before the peer is deleted on that path, as
ath11k_mac_station_remove() does.

Fixes: e7495035286a ("ath11k: delay vdev_start for QCA6390")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 09fc64755154d..2ca26381c5265 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -9893,13 +9893,15 @@ static int ath11k_mac_station_add(struct ath11k *ar,
 		ret = ath11k_mac_start_vdev_delay(ar->hw, vif);
 		if (ret) {
 			ath11k_warn(ab, "failed to delay vdev start: %d\n", ret);
-			goto free_tx_stats;
+			goto free_dp_peer;
 		}
 	}
 
 	ewma_avg_rssi_init(&arsta->avg_rssi);
 	return 0;
 
+free_dp_peer:
+	ath11k_dp_peer_cleanup(ar, arvif->vdev_id, sta->addr);
 free_tx_stats:
 	kfree(arsta->tx_stats);
 	arsta->tx_stats = NULL;
-- 
2.53.0


