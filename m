Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26D0160A263C
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 03:01:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NmhU7PJB;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=XeKPxx2Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CNyBMHJKullzpW4MqTwI76o13ynx3s0jwAf7EU0zDl8=; b=NmhU7PJBiOwIWR
	Qh8D7CzogXQ8a7CtY3LGCYa2+/2SxrIhglwfzvlVm+l6os+92V4Ws54bkku/s0rj8cVv9RE37/q75
	zC8awrmz06Uo/wfBx6JYsLQ19u3s3XlHCGLKtfGZRsa0WucwjT2TJICZRCmcQROsZvFKuaHPPKaWK
	AmV81KpWj3Ex48WXsDsiB47mYCzRZDnId/wAz5gwhtzo7T7LmS2VrN9HyeB0kL1RFsWCuOpgLeHzj
	76gPFBIGxvkBUpQPGpSG0rSEn5nOtiCqzDW5ik1L+mojS7HuLV2yVUviS19lDx0+Ph7CfEN7nqcZ7
	NPbdDsuJDOAmDRRjR+CQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCbH-0000000C0GW-2zyb;
	Wed, 23 Dec 2026 03:01:11 +0000
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCbF-0000000C098-1yMt
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 03:01:10 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c5678b92ac1so210718866b.0
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 19:01:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994868; x=1798599668; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CNyBMHJKullzpW4MqTwI76o13ynx3s0jwAf7EU0zDl8=;
        b=XeKPxx2Y3oJGLCvhHGIViKs47HpBbnoVb7CW/zyQhUGxKIXVTXdgSpKMUg+yJ7mVOy
         XosuQEjYkWZ3+bn4P3KePhC5jhziXuEXWAjzkWtWgjculKg/huDp7XL4wht0ujUNH8Hy
         2KNE4NM1hoP8u2py15QB8FKTpdpr9zofcyp4kbZRo375AnOjfvGM+vAzlNF9zM4abifE
         I/8BqX0O0445+omAoBqN1zq//nxWMuXE0b9U48zp6kIoXeoB8slmVR6Ljx2wMvCoCziv
         Wokcpw1p6pApmgyKhX8CjYu1b+iJO+XVsHahQnDWD3uy7aPQkp5e6S0TV3wq0iBcJlJQ
         e+uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994868; x=1798599668;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CNyBMHJKullzpW4MqTwI76o13ynx3s0jwAf7EU0zDl8=;
        b=dTeH4LUvCHFTkpqnIfR48Oy3tkBTiizpUus1f/3BW5obz+h1sfzZgYkVDaKH8mXK+V
         fQ3TS8hyPmuwcCGmaEmdFAY2Y55OYFwex47ZAph25W4d4IzqZfsNtUtVM8DefRurRjmB
         oeIoVGuQZ6mtSc/Y6GDTubNGKJfi0h7zDk6z1IPUYLjrRlQxowE1Uod8IWqie8Dp0pWf
         pqEZURXOaZMqzv0RVWRBPb/utQjNJRxHicdU3Y42sreAaPSirJLM4tjv4iI/lXWHK/Y8
         EKaeMq4FJIve4k9wH3yc1NnzQ5LJirgvguxGlAOsS+UCoSQgNeE+4ehYf9PVB1Mr3FuN
         SZMg==
X-Forwarded-Encrypted: i=1; AL+hErEG1L+aHjaQvw71//YVhzbtJ9FGkyzjkaFp07y4QR8AzpyZoY6B7NFMv9rLpmkVbw3WtXW8IMQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uHCI3I7S9SqoR0vb6kmnXdeKeKCw49xtl2udPiFe1XZPCDNE+Iq
	yHlZ8k++RSh2b+3+uLL7EkfFGYOk24RV5nDD+5C/in0mCqcBoBTyySSrPmgNvOSjeg==
X-Gm-Gg: AZFdTZf/0uGfWZaYRXTNFE7gghkAkWxP5+VvqhLlY2R3TA4uMcCljPaA6/ZmYkfaRnE
	CM0X2wP7rLSu//hngfh8oA7UfVw+2IKzeYGpqZDKAgvm0nBpuZxU2nrCS5FHozy1GS+XhEJz1m1
	oHBL+SMCZtIM7VUjkqk4hib6mDMYjZP0y/XqL5KCmAhh5E2HkxLm7zurTZ7R8KEoMCuV8uv8/hO
	ATz/bWQWqg6rtx0GYr42eovgD1Eif66WJ1hQAJElXwPxO9FnEZL7ClQERifdML53HOGbbQOTl1R
	BNgBppTIWUbGd5MoKKkDCBmFczak/j0QLlNYkPbpChdaFuEon++4T1lHPfPhR6gM3RoorrJ9ZC6
	LW2ZTovo6BB1YcdLVhZbtrCJQqqDuvub8KLP2AXUtxMyGXWIIAH6RApHukYtoop/JXWFedYVj6v
	Ir30MZMNewNAApcRdAtREjsC419xUC05DNqq6UEBI3EcwrEIhS47m70QDxihOfpGxh9KSow9hrY
	hAPtw74u7kL3FM68wFHsXbPS3vPPAss0O2tWovsS4SvikLtTc/A1/lAju4WiwRRfy2J8UV8flAa
	FvhyczGt6oXpcrZVqaWvxfa1c3TdMIGgr1DOyIu7qJYHavpZCCI3ehphHn0a+oE5bTU8vRY4XN7
	RkYON2esPyW7gva49HWJ+GDGMiFROj7vUggTrfo2YnDAOBMty4RO8RVwQRFFH5vXKat6ECIYBfm
	60SYCEY6Lr2/0lyG1B+YKSn0JoZLSadKQuxF+enyHl12VCz+EAWR4d9h2dmZuVmXd5+SgdRiRvy
	O8NKIOl7tLoxY2rGeFXgVrE6bNIGp0xwgkZHIrMdc/agTPaUNZ59AOtALMIo+aZ34wLKynXcIVo
	qOZ9Q1fLvuAP237QmqFP1wJRRhHp9HLOIg==
X-Received: by 2002:a17:907:3f28:b0:c59:9748:a2c1 with SMTP id a640c23a62f3a-c59ea8016c7mr275220166b.10.1797994867721;
        Tue, 22 Dec 2026 19:01:07 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:07 -0800 (PST)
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
Subject: [PATCH ath-next v5 07/15] wifi: ath11k: refill the RX buffers of a reap that completed no MSDU
Date: Wed, 23 Dec 2026 04:00:41 +0100
Message-ID: <0c84e5196a0bf90ee5cf4b9c3c922f50bf6f03e7.1797994596.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994596.git.julius@bairaktaris.de>
References: <cover.1797994596.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_190109_538014_F082497F 
X-CRM114-Status: GOOD (  11.10  )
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

ath11k_dp_process_rx() returns early when a reap completed no MSDU. The
buffers it took are then not replaced, and those of an MSDU the device has
not finished writing stay on the on-stack list and leak.

Process and refill whatever was taken.
ath11k_dp_rx_process_received_packets() returns at once for an empty list,
and frees an MSDU whose last buffer is missing.

Fixes: a1775e732eb9 ("ath11k: avoid additional access to ath11k_hal_srng_dst_num_free")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index b1d39120b428f..acda84752218f 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2878,9 +2878,6 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 
 	spin_unlock_bh(&srng->lock);
 
-	if (unlikely(!total_msdu_reaped))
-		goto exit;
-
 	for (i = 0; i < ab->num_radios; i++) {
 		if (!num_buffs_reaped[i])
 			continue;
@@ -2893,7 +2890,7 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 		ath11k_dp_rxbufs_replenish(ab, i, rx_ring, num_buffs_reaped[i],
 					   ab->hw_params.hal_params->rx_buf_rbm);
 	}
-exit:
+
 	return total_msdu_reaped;
 }
 
-- 
2.53.0


