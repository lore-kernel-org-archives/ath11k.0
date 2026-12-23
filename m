Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C29260A5BFC
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 13:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PJu3hyzu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=L/Xtadzj;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=dH/B50Cd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=297k+X2RH48XDpl61kkSSZFFAmB7XNBQmyL/Mv44iyU=; b=PJu3hyzufz1K+R
	rAHNiMMUMEEBUgzWKYGXN4Q4nI/eTlEoKtAR+oWYE6PN38Y5h6jaGxTRCD+4s9iXGL4eSplxJoLKB
	PqnT0R9tIpN6zdskEWQBLWvhyJ6MycadF/1LztJtobGtG67Im9ovMotocGTlMOp0eeR9iGijss65q
	8AKR/EQnnAyLWnv2aKFoTs2pprriLzW+/2d1RsVXtRk/12VY69qXrReNawA9clZcvbfA3/x68GB4x
	Ltb9ge29LNa4GCBEDsatTB/vIQDhxtg+RPVtEuI2druM+cZ+YBD/bwL3+9qQCAChqKUNRVbXGeYpR
	3hjpCTOlSzHQw9OvjNEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMo-0000000DTlk-3LaQ;
	Wed, 23 Dec 2026 13:26:54 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMl-0000000DTbF-3P4s
	for ath11k@bombadil.infradead.org;
	Wed, 23 Dec 2026 13:26:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=297k+X2RH48XDpl61kkSSZFFAmB7XNBQmyL/Mv44iyU=; b=L/Xtadzjbs0UiiMYLLjzAnH/2V
	MAIW40l+23SQeRmHVneG7f/Ku+QK05FVcoZUboA0Xi9hw/XDeWNP60ilv7DoINF4anGyfbULpizsB
	BPwhjfYXsHIKdmM88Rr3o/qN7ZA4LquUppEJUacUY8U1qwKDkUr3vkZxo5KMDL3exVE7sFFv9thgw
	QszFfrm9Iw5MvrC9V909/HZZDLgaRsoEcwEualS0BExApE0KC6hpExi9KhJSCvAtLQkofPhRXivIZ
	CqcnciVRMAuhroCSPPzf+IkPCn/cH8tiO8v1cfQyyN9TU6WSLgC4Ge7EMbdZV8eWWErr7GRr8CbI5
	EDIaNoHA==;
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMh-00000008LVp-16vC
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 13:26:50 +0000
Received: by mail-ej1-x631.google.com with SMTP id a640c23a62f3a-c55ca0025c1so302942966b.0
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 05:26:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032405; x=1798637205; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=297k+X2RH48XDpl61kkSSZFFAmB7XNBQmyL/Mv44iyU=;
        b=dH/B50Cd78DQjyetcfJPXAeBdnOm03mW1DqZ89B+8NKQAnWxrAYN7B/Z78nXYIMrcz
         UDSOkp2IT6O/hGLuqoJ4TmQnf8gkGc0I+TD/gnKt222AXHfzw5ApEQksgYa626K2KIpH
         HgUnFwtGU4MayBUbhslzXI2PDm+uF33uk+Q1AZt1AV9499m4TS99X8zgqw1/9Dgx4w0A
         03+zqEfgRp7OmU17CYHeqPC/kwwhxJ5AUnL5wo/UHc9U3osAbuS29KtvpXWwzhD27+4+
         s45V+4M/1agcDIlQLgKXY3w3nFvlZAym0j/qBV1lcpJhTeFaVQkJDAsyHj34wyHxHylE
         6VHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032405; x=1798637205;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=297k+X2RH48XDpl61kkSSZFFAmB7XNBQmyL/Mv44iyU=;
        b=H3LovJLkrsiVZLh54FAtvqnw7Far9v5SWfQ4nEsNjPzh97GbJqY2oPmFdU0ThgWFmd
         7ebCvgjo8efCLoR2hmOyITKXp9sd+LfhGkvlPCQLuayKiEUH+J3xWd3CHH3lby6KgCB/
         1DqXzXwAW2FIRZeqOV6UFp67cllwGFvVKyghSmRErKggmIPfF/9LpOW0ioBgd04BzaEJ
         mYQn94p+7KzIe+TBrxWcCHBd+1xhpE7w2mdlel2LdwHGf256nuyE/f5LFzQJeGQzZsCG
         7yZKyKJxHqABSZWNirUVMlLYhsKZJxQNFB3RZAGkg8TzApHNrRmjsoGQkIzEO/GYFkPc
         qu8w==
X-Forwarded-Encrypted: i=1; AL+hErE0789oCbK92RZhYLXBTwb+7yL7KLHOWVeC3YQen8f81/PeN83rbhG5fQ4/vF8jb6dDVQnFKAA=@lists.infradead.org
X-Gm-Message-State: AB4q+uE0/kBCL8S1KdD6lu2UhwdD1htAddHkR986QZSnTmcZ73RYev2K
	d3vhiYB2Pjre/mvkOX4n1Miik7FrD4XR9QXjIVuCTx3lwjv9RcW671UDH+rt7cvfyQ==
X-Gm-Gg: AZFdTZc5udeP6tOfLuv0LbXFD/wCwIlKL5tzarDG8s/KyyqibgUWz075gxsaRuPiREc
	BO788h8vSNNNxE5uGlUY2RTeOAR0eIvCqQas5Bbaz1BZBwqJwn9TGQc7of7TVKr1vQNcyLzDp4j
	y9CDTuD91QtFKT//1lE2J7TWqlm7pPbhuAoaYLdaPJtxuDqkUh+ldLZtjY26DiH28fbECLE3Z9k
	KJTo9kQiMhwo5RJXIh2XP5cLxwNuGihVrcoddHDHI2qaZ7KllQm9SSBimMwmo8OTyVmQ7MrZpdO
	DYP6b0IWPSglUj/jd6jhCeMARrw6OsuZ5uOtUg61Gx9iBcd4F/5l5VLuMKQ72XrT++I58v/+r9X
	8zxYGtDRVZh/qM99kuYNf+sUO49kGSrXBkbf6Qvy25n7SImmwgUY3QpBJFEVmNWrOks8nCGie7s
	V+Gor/OF7SgOWDVU5RvDSGi0wmOUuhdN7TQIUm8wrZNFTYdzRjYf6aZ/4+Vz2dqymSYPCYRgXTQ
	JI5ZWwr+bhlTRrC1wEhftrkC6HtsxoaBP8jIasOqRUKId9Nf9a0lE+pARTesGs6ssOiVmPYumZ3
	OgBSy4rWYdL2xzyleJk307S2yLles4Hw6QbTsiyUTLc3txNXWmTJyBF335HpecdJ2EsXlQz/W+l
	ZH1RzJg3sym6lczc9DiZGHZbUVGWsm55nQFGjwKgaHO2V765vnAb6ofxEN8Mnly41y+uQNZ/QPo
	ZOvFUsm4nGUCy+xVHQJbGanhBYkqLLJzSRxvJ+9JYMPQfeh+3/6ioB7wpVB9BCs1/Nk01g/4Nlq
	glhsjHCaKT+BDnsNoNRooJIpMlf/KyzRvmJICmadGwT8G8BnXZfu8UxaNUYXZWPk/6MLn5BER1p
	lrlncIKTSQlKEsDYqc/FSIf4+fyL7H38JuzepmecZ9TPMWkHc4euQC8=
X-Received: by 2002:a17:906:c142:b0:c55:854a:55a7 with SMTP id a640c23a62f3a-c59ea7d3ba5mr461835966b.10.1798032405529;
        Wed, 23 Dec 2026 05:26:45 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:45 -0800 (PST)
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
Subject: [PATCH ath-next v2 08/14] wifi: ath11k: clean up the data path of a station whose vdev start fails
Date: Wed, 23 Dec 2026 14:26:27 +0100
Message-ID: <c38440d5d594d203cd7b7ab35a363e41840df1b5.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_132647_501837_7902D8B3 
X-CRM114-Status: GOOD (  11.15  )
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
index 87c9c596a1673..9317ed9278a8c 100644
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


