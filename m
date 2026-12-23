Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB9EC60A262E
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 03:01:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HOM8M1M2;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=K8sh+BSC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Rn0GSMzTTpzCv5RvfQt1w9ESWDvK6kC9CM5++Be9lZw=; b=HOM8M1M2GGaZQh
	5x/hwy3K68TEOWZDzcM6OgJreXVH45C8zOh7kPfeb+TOzfb+dV4COqU19mvy0jtRngLWNP9MNRoXk
	JubSQO5gA4n4IDtvaowTJ/GtRt711Vol4Xwg/t+ln27Pu8dW1Qfz9rp81pxeImEH1tEpxdON46R5R
	FHngVKcFkAalJGZ3ssX+0k5Pf9vRZ3BLGMoTZ6//j56l/GW7gzGq7+EsFu9mZEjvMDqi6ZwVZgLgI
	CrEqd0HQF1lBiV+a/+8WETiAgybleNWxtCbwd9J5c1rjocEomqzKUaRcTIpypiO/WpIGB2UgYv8QQ
	VCuUWsGm4P5VcEcSE2bA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCbG-0000000C0E4-2Mp7;
	Wed, 23 Dec 2026 03:01:10 +0000
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCbE-0000000C06Z-06UE
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 03:01:09 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c59a3761303so230323266b.3
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 19:01:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994866; x=1798599666; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rn0GSMzTTpzCv5RvfQt1w9ESWDvK6kC9CM5++Be9lZw=;
        b=K8sh+BSCP31NcZ3hR0805xiqjl30EnEJqcP7bHgEckOE8DDd53D60ukC0/YHPngCAg
         CYMEIUadquB2MA9E+7IGkhCHUrqEDw9lJUePFc8bM+/C1+kY4dry52f8smDuD66m+tKg
         Z00C7B2R8TYM8BXTKLSxJtErk/rsfz1UtRViB0XTvkEB8YVbi2EaFmOHp+J0/o74XcuD
         ATHlY0CHekXMUyI744hfj8uNGicvCJmXp5P+vc01+aISX7wmkEmHtcCt70lqlDN4cJ5F
         /BNj+HxUAG446+tLJlIdoxT+qQw2dD8Q6XLHX+vGlnjedsU34GLigGnIvQTeFiYcGAIT
         Y1iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994866; x=1798599666;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rn0GSMzTTpzCv5RvfQt1w9ESWDvK6kC9CM5++Be9lZw=;
        b=OaBwHJu0g+ATDtMlLnbtF3bmCs33ah6oEtowRlKylnqwyFBN44sdukoiyf2vOTINFi
         WTeODCDzKH5QRtMx6XjTnB+bFED1PRhng1Q81jdHXql9orS1J+reVgcq+qSTiaZBckPg
         jxYsDtXM01F3MteCLtHOnSZwAUrUkkHmFe4F5Uij7FaEg0E68ipxYtM7xKa0IK8x28k1
         ByeC5WsqmrBXKYn6LHzHpqGsRqDPt6chCl5Rwa1ObBeV8fHy4FIKmjyVhCPbwWMRcqVy
         /IJwsNy25M03Laz0pQd/l5Iv9U4ebKGZm3QxZ/w+XWyeQYVmp+dJ+Hsh2a13UivXP2DY
         Rz2Q==
X-Forwarded-Encrypted: i=1; AL+hErE4Ggld7UMVfggO7Z6bjUywXRJls2Jm0Z5mp+3gLof8twBdhrUuYMAR9d2P8TF3pODNDDeQSjk=@lists.infradead.org
X-Gm-Message-State: AB4q+uEY/sJEcBVMRMBc1Cje0Bc4IY2K+kIRya4iS/rCKdjBiBvQWgjT
	PUzSVPwIps4M9ic+3OYK8zvA+K+wJkLp0xXwzFm9UkXIYUY62n5bcmkKIpF/rdxzig==
X-Gm-Gg: AZFdTZco/dt8V6u/7RMdl3TNbC4Z/ppDDtPwe4cOCwQ1rFurQgiu9PerJwZEtkreCTC
	PH67MFprGL4dT7rM3596EXKdsL+mM0TMsiJxKDrDsVtCV4i4+uNYgUqhue2B9+R3bUGlRlQGYXv
	enZONUR5OLU7NER8P6PV/7RabGoCON5r4T2dZsg66cmSBs411/jJhhjZRZBEPXd2eHXDYmVV4KB
	96BsyrmXeJnBcBwL3Cs8kWbf+yqnZLwUK3srgUkwzPLvLB9BiC8+C7cdglBL+fRyaNQvtKTmkUG
	3aj57JeSsOOtjW1HEhSS6CQ59mFrvuMcoyAwjdByNrReVa3mjiw6Ml4vRjLz8eB4K1WlVq3dNtq
	CpEbeB+eX3skGNMnY3oAbqJONms+h6wb1qkEeFKZlO5VhfdGrbIIhYFbwK0qxITDf5AzyY3/ev/
	RStKhmP/wTxOyqU1Xbrwuszs5JA3x7Dmw0sDYeFLd6ZTeL/eJYo8FGek5Tt25GPgwGFZqoS/DvY
	I8/WGEU2FlxRMbXB1yYDja479MfwXVidUIN6hdynDMqe5PZ7dWcFwmafUimNiLn/1YhNvMgahCh
	MaKuNMsLj7yQ7IZaZeSvFveCAqXNoiLn7ZNM/NUTvCdBeQC7Zq27HF4fVTcQlENLfkKkmgiHO+W
	AhGudhAtiLcHIizosx4ziwFqFUc3KZbLXEGFFkEmLx5KD3mLX4H7mRZFzDrEzbSKwgYNbFxbHuw
	iA6kg+t6ToROiecU0BAS6FhQ1bcoL1YWsaooT6fyxilmsKL9z/uCnYGFbOlr1WrWr7Jx/68K4cB
	voR2hrFMTqd6SVf7loPqYChvjvcrP23CwECqAbDWHHLzMhzuozuCFNgNz2uhoxzTc5L4mgK3s+9
	r9H22gf0g/LSsL++fmmzqKfN3yeUvU0J2g==
X-Received: by 2002:a17:907:94cd:b0:c55:699d:1b19 with SMTP id a640c23a62f3a-c59ea80529emr310947966b.21.1797994866381;
        Tue, 22 Dec 2026 19:01:06 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:05 -0800 (PST)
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
Subject: [PATCH ath-next v5 06/15] wifi: ath12k: clear RX_FLAG_8023 of the receive status for each MSDU
Date: Wed, 23 Dec 2026 04:00:40 +0100
Message-ID: <ffefb370c82a217a2ca3f128b3acb88cc2d4c68a.1797994596.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994596.git.julius@bairaktaris.de>
References: <cover.1797994596.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_190108_099160_C47D90B4 
X-CRM114-Status: UNSURE (   9.68  )
X-CRM114-Notice: Please train this message.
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

ath12k_dp_rx_h_undecap() sets RX_FLAG_8023 in the receive status that all
MSDUs of a REO reap share, and nothing clears it. Every MSDU after the
first 802.3 one reaches mac80211 with the flag, also one that carries an
802.11 header, such as an EAPOL or a decrypted group-addressed frame.
mac80211 then reads the 802.11 header as an Ethernet header, and the frame
is lost.

Clear the flag for each MSDU.

Fixes: c4aa897fe234 ("wifi: ath12k: Handle DP_RX_DECAP_TYPE_8023 type in Rx path")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
index a7d27f28caa85..c9b4ca62190e6 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
@@ -410,7 +410,8 @@ static int ath12k_wifi7_dp_rx_h_mpdu(struct ath12k_pdev_dp *dp_pdev,
 			     RX_FLAG_MMIC_STRIPPED |
 			     RX_FLAG_MIC_STRIPPED |
 			     RX_FLAG_ICV_STRIPPED |
-			     RX_FLAG_PN_VALIDATED);
+			     RX_FLAG_PN_VALIDATED |
+			     RX_FLAG_8023);
 
 	if (err_bitmap & HAL_RX_MPDU_ERR_FCS)
 		rx_status->flag |= RX_FLAG_FAILED_FCS_CRC;
-- 
2.53.0


