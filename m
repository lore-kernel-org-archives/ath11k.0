Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2615860A380C
	for <ath11k@archiver.kernel.org>; Mon, 28 Dec 2026 13:15:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rZG23Ijb;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ABFbdHkP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ekVa/yLpq6m1EGBdIUAVXyxiP1VJwmKMkAsRYsrRNFY=; b=rZG23IjbmF6aR3
	zw9BncvHlg6HufQgoXCw2iZGvBEb4Ip5gNlkCyiBPmARL8WJ6l1Iuod9fBdLH9Aq5Xgm0/N9fXGBh
	pYlTVef7ha4xKjS8w6ISjKhm8YKhBGxz1zz5h173G2GBpI7oav5l639IN31lBmGwFXs6fwDRQl0S1
	oti5MfdwdBy4l18E8stOFG4B/pBp7h7w/wm0XrIdVkPCxgvLQzTFAO5lGK1NUNM+OULJJQ/twwOdK
	EdixWe87AytYhT1Llg5LgxopgwMbLGm4T184DYJh7HjzeXWY/pH8uK5FCmel0A/bDVhlN/rNjuf3m
	7WvZmmJda0fjI1Jyk/Yg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZh-00000002JM9-09As;
	Mon, 28 Dec 2026 13:15:41 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZd-00000002JJ1-2Pv3
	for ath11k@lists.infradead.org;
	Mon, 28 Dec 2026 13:15:39 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c59a3761303so806673066b.3
        for <ath11k@lists.infradead.org>; Mon, 28 Dec 2026 05:15:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463735; x=1799068535; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ekVa/yLpq6m1EGBdIUAVXyxiP1VJwmKMkAsRYsrRNFY=;
        b=ABFbdHkPBTgoqzjqYJi3My4aVStwLp9enVpk6/v66LZmb1Y7bQA5szKAMYTha6QHea
         H97cYOODKmL8DpIPZQxK44lP6vy7YSBXLjUFhSeykTHCcaEt6/mcWLV4DqaTD4D0EDZY
         CmpYXyFCJpeXJ6kKc/GS88o9nfCw8bM9E4omFvClDSMyT2M9v8lXblntNtM8av1xbW+4
         TOR1SnF/nxo2fjlqOZQijXoJyE1E1OxEAGiq572KoUL1dwhpyAtpAPrAOgthkVkuNX9i
         AfF6YCeG2tfTJht/U2HL9LHwU6E0lSldMCcqRV4+VgOW+AAPWXhrTaqPhlEhMJlYPOh5
         kEMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463735; x=1799068535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ekVa/yLpq6m1EGBdIUAVXyxiP1VJwmKMkAsRYsrRNFY=;
        b=bQODzEg8UxGKAf4ZANoLfsew5hcjPXFWTkHjn5w5v0MVHICkI2zWGvwxMO7trD+my5
         4oiQ3IsGM5eZb35yAQ/dLzVbNCMubOyIXzq7kDRFgCzUdraXEbZkVgAkszhO0wKYlV8B
         XZesMwtlZdLn+2pTVIO6mTK65bA4SsDID/gln6w1Z5/BVTbeSggj+YMMTY6sMxOoFU63
         xC6CIhwlxF++9ZhQWEM0azpuneuJ0bJ7Hy5uvX1mRqx041kO3+vgVF+dx9xo6c6jRQRX
         YgtCXoO1fRwI5lHXlAgHolsEdXiFIlk0BZ4tMtiLHx3MVP5xDHypkRtyAF2a5h44YBNZ
         ikMg==
X-Forwarded-Encrypted: i=1; AL+hErH0D74PWOFvzDASZ/8ytMmmFzj1FEKFtTBMIoyq4olm8EZk6LEnUvl8bjtcSCAg4w0UJ3A1BSs=@lists.infradead.org
X-Gm-Message-State: AB4q+uGxitYwcn20+6Fx4u478eeqd7F45k0y72uWdDU7EHHAPEiUYd7P
	jQNMcpPud/cKb9rWRsjvx4WdPwvcILD8TzvOzijMa8HPcYR1icWtW5pT90vCbnVgRg==
X-Gm-Gg: AZFdTZe1Vb4twICRnVrtWt34ritKX4fXUQFGUqv/hcGG3P1zLtXTw8h3TudcxfqYFn0
	zmm0qevbvVYDolj8YnjTuyT+ySMv8u98QdrZcZVdGShEt6ih8SZ68Psb/7scTKsqQgleAqWKrpG
	3VwIWOar7vcWw0dX+DFuD3bzaDog9gk9vNTjE7d98u/RQeUKPFGNrZerttUufRFtwo90rh7Mx35
	tfPX+va5llJz2UW7GOHMzJSCrh3u42wWkmlFMteD4mstXOZgPEKLkQitUG60bPpbDSY1pNDHjfN
	9u2Aj+XIo4bNe8YluixmC3ptXgLRSJURcWdUgKYFJoZrV7z7WLVctTE5LX2MA12/ciAzz1nEqrn
	3ux321o+weel3G42hoKEoaf9Yupv6YINNFV387PtUjMSzo9hZYMOyEWmuckDV/a+AiiyWcFDCCT
	XagX11JaemIcBWuWCYGrLk84sJD7RrfBh+5BG7D7HtT1q2J5a4+ZOkuyvjnODCMfCUcvT5I7MKm
	6T8SUNG9rtwir6cuBBspRBj7ggoYekf73P+DyESGckE9UBAFBbQ4sM5U8VKbRFM9SpzVa1qKQCz
	0S5OxVkfkp2BB4IO/VvHnS1oXHR0c/IrgOG704RCyONssmQSkmAs59UA1epXXTau4ybSp9lQQpi
	tQkNLq32vp34HbKTqj4Q5kk9WnwTSWemcE5WqTDLaXWINX7mLpdLGGk5e/hRFqlTrFAC3HnBYTF
	GX4C7cDEAUZbTc1aZbI9F1bpF+8Vt584nr705RmgJt3dzg2KMujqGTPR8bIupQzjqxuTK1E3kTz
	kWnTXHiXXqlrPK8/JKssTRlIW/8cf8Qi3GwDbXqD7Hv4QGoJXEWbeEyv/D1w8Mh+ztBgHmHofFA
	zuHYzDBx4gt0UvQjhIe7+1+3sl6KLZKVoHeX6WtDMtayIVWCd8fuDGxrbIZTcqM=
X-Received: by 2002:a17:906:478f:b0:c52:5e86:a973 with SMTP id a640c23a62f3a-c59ea7d3b6dmr1204456866b.16.1798463735088;
        Mon, 28 Dec 2026 05:15:35 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:34 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Sven Eckelmann <sven@narfation.org>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	John Crispin <john@phrozen.org>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Wei Zhang <wei.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next 01/12] wifi: ath11k: keep the TX power over a restart
Date: Mon, 28 Dec 2026 14:15:21 +0100
Message-ID: <6ba26c4785c0a93a7dd321dfe5059a49fd689e2e.1798033252.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798033252.git.julius@bairaktaris.de>
References: <cover.1798033252.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_051537_635285_F90A0E55 
X-CRM114-Status: GOOD (  12.80  )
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver sends the TX power of the radio only when it differs from
the value it sent last. After a firmware restart the firmware is back
at its maximum, but the driver still has the old value and skips the
command when mac80211 adds the interfaces again. The radio then
transmits at the maximum the channel allows, whatever user space has
set.

Forget the value whenever the radio starts.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..e2948463cd595 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -727,8 +727,6 @@ static void ath11k_pdev_caps_update(struct ath11k *ar)
 	 */
 	ar->min_tx_power = 0;
 
-	ar->txpower_limit_2g = ar->max_tx_power;
-	ar->txpower_limit_5g = ar->max_tx_power;
 	ar->txpower_scale = WMI_HOST_TP_SCALE_MAX;
 }
 
@@ -6715,6 +6713,8 @@ static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 
 	ath11k_reg_update_chan_list(ar, false);
 
+	ar->txpower_limit_2g = 0;
+	ar->txpower_limit_5g = 0;
 	ar->num_started_vdevs = 0;
 	ar->num_created_vdevs = 0;
 	ar->num_peers = 0;
-- 
2.53.0


