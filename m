Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A178606A31A
	for <ath11k@archiver.kernel.org>; Tue,  1 Dec 2026 02:27:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Cw/r0sR2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tzf6BVFG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oY84P7SR0hLCBA4foDTwk9DyOKDxwU3gPAa++A4UUjw=; b=Cw/r0sR2WXeDYE
	TcFwLs6hDqnWH2j7Uu43vvh9gVHvfkRid1iBk6BIsKaCf9Pwf0GDQmGodgY4+vbMyxibxqt3g00Fe
	0bkqWqDQFAk0OPYKC4EghneqV6qK+bvyd6eo6zY7A7b8IVT/6De95jSQ0dbcwxJS5rmOFpyRVqJt4
	vj8bkkkE0Kh7jONAgvz7EiaqZ8BDstToS6pqR4WUTd69b3BnMU7ErmJnA/S/aEKFhyynPPonv3ZBy
	SJLOK4FxUZHhh8WQcL+lInA/HUh69x2aK6HtosPz8KwJCZSDGWhwthyQE71iOKHJxpjLZerY+dbSY
	9DHs1PYvCQ87tYJN8eTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDag-00000006K3V-1yZa;
	Tue, 01 Dec 2026 02:27:34 +0000
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDab-00000006Jz2-3yQh
	for ath11k@lists.infradead.org;
	Tue, 01 Dec 2026 02:27:32 +0000
Received: by mail-dy1-x1331.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5102639eec.0
        for <ath11k@lists.infradead.org>; Mon, 30 Nov 2026 18:27:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796092049; x=1796696849; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oY84P7SR0hLCBA4foDTwk9DyOKDxwU3gPAa++A4UUjw=;
        b=tzf6BVFGrInsJLLUHA47dHH14aFDW97NAmci0mUsKPseXFsgp83F42+Nh1rs+5VDwQ
         XStoY1AVnPNNUTPaZFJVHKfgRHcGrCsFa2GLvRXDM1UtU+WznMuyD8ylxQ2hXtygLasZ
         V0kAB5xPFE2NbfgX4tug1Cidmr8cArPD11vJohmdjWrj+zPeh0E7OMW28yRcNG6Z0dVS
         WC4pZzMcSWB3soIifXOQX6SgxwCiYx3VYSci5vNGz9eupi3itkEMazwUcd+1VRlyJIht
         dZQotwAdtOj/776bwR1qHmxNxyYf71VdgzLuYVqxAJvKZKX+pY3tHGqX/hZPSKaJXtqW
         F0Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092049; x=1796696849;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oY84P7SR0hLCBA4foDTwk9DyOKDxwU3gPAa++A4UUjw=;
        b=kQqsG0rIqPZA/eN5prM/5Wd1rD98Bu45tqruxUPMJPLPivibWcP+3onfOae4ncF2V/
         BE9LsgGmTt1+tsAlj+ruMcP/+NYycsvMVituujRBahtuSXGyPP2mlutsfFHd9ZxlLLzn
         UQGjg133tD0N7RQRyxa8G2ymq7tUE+FGijuhDbsQgszuWxCc3B1dVBQxZKi5tlNFHEIl
         GPR7jaj0ST7QSTTLNvohVTbHCn/2LUGUP4BoOtcqWJs+6mF74FCnWX51pGkEs266FDFF
         ddNvLRdYagh6E9bNMuK27XuZ1TGStZ/blZd2lb+YRD1nUEPCRAmTPgtM/Uvj4iTOKBOJ
         Fr4g==
X-Forwarded-Encrypted: i=1; AL+hErHnfF1OiOJ7CwzY2tc4R2I1G7FzLXsm58ukRYEo/O9y8KpnhSkfHHW6g2Z5314fj8SEt4zXXbE=@lists.infradead.org
X-Gm-Message-State: APuU4Z8Q8oHNvJaTx3juIPSKe0qz5P1RVoLrvyz5YFj8hAnImUtxMAqF
	ZfpF5JFLUrELsYpv997ZkOdladRUvPbnO8e7X+TLGwHPAZ/ksvHea+cu
X-Gm-Gg: AZFdTZdyZ4mmhaAjKufuKeiXuBD9aSyTFToGs25t6CusuI/g5vscCINBgVC54WkVN+L
	oIMUoAPoU7O5sWTn5sPgibNh3XNp1Qc4aQgnNNADjKAOsUmY5JE1IqlV3lYLHvQMUBOFlu/H4pW
	rnvZsJgYtnyKnI5WUf1diYFZGTPZOZ5i4VyVCnACmzcVIZCwpayYYeKHRsn99krHPdbKxZhynkQ
	VfpDAJRlAillCwgF4bXF9wFKuyTTveXDfsoZwgC2PDvvl3RYjppL+nWWmFBPpxz9N2KW/5ZQc+K
	xS0p8QMLqoGivOHfmboNah/yjAiWca+TVb9Q08afX/qAXZTXpitympQqJV6QUSTjevNIzwv2nuZ
	3n27s72s6Iq5yPGkOTTgTeOC5Zh/lM0Pjlp/GCgxS2GIqvs7oW53PwETjaMox851KSzUEU0b67T
	f5YOBYVPzfo2SF+SyyxQpXuq7N5DBsFdfqx1sUrK/g/cGMplz51gl1RJ3N5d7nM2LBAeZgk5dEc
	0jbum/4g6PXWtzCEc2t1tXA8BX9abdke9DQTTwI4ysB6IvAdPCenodJ6MNnVz3Z8FcdNRfYFR0p
	76Lg6HKFF+OYAU7vDdo8/kv583VsQ3MFYZ+Mz6MTVNJS5AE=
X-Received: by 2002:a05:7301:2e32:b0:387:11c7:1ff0 with SMTP id 5a478bee46e88-38711c72693mr3637479eec.15.1796092048944;
        Mon, 30 Nov 2026 18:27:28 -0800 (PST)
Received: from henryzhang62-XPS-15-9500.. ([24.7.106.8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385d2b93dd9sm116475958eec.24.2026.11.30.18.27.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:27:28 -0800 (PST)
From: Henry Zhang <henryzhang62@gmail.com>
To: stable@vger.kernel.org
Cc: Lingbo Kong <quic_lingbok@quicinc.com>,
	greg@kroah.com,
	jjohnson@kernel.org,
	linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Henry Zhang <henryzhang62@gmail.com>
Subject: [PATCH 6.6.y 2/2] wifi: ath11k: modify the calculation of the average signal strength in station mode
Date: Mon, 30 Nov 2026 18:27:21 -0800
Message-Id: <14565cf0fb7f881262795e86f35580050ba2cd69.1795996800.git.henryzhang62@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1795996800.git.henryzhang62@gmail.com>
References: <2026112814-habitable-falsify-b2ab@gregkh> <cover.1795996800.git.henryzhang62@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_182729_991983_D73D05BC 
X-CRM114-Status: UNSURE (   9.27  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lingbo Kong <quic_lingbok@quicinc.com>

commit aadeee47e9d7ae98f7116f63fa63fcceffffc65c upstream.

Currently, the calculation of the average signal strength in station mode
is incorrect.

This is because before calculating the average signal strength, ath11k need
to determine whether the hardware and firmware support db2dbm, if the
hardware and firmware support db2dbm, do not need to add noise floor,
otherwise, need to add noise floor.

Tested-on: WCN6855 hw2.0 PCI WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.23

Signed-off-by: Lingbo Kong <quic_lingbok@quicinc.com>
Acked-by: Jeff Johnson <quic_jjohnson@quicinc.com>
Signed-off-by: Kalle Valo <quic_kvalo@quicinc.com>
Link: https://patch.msgid.link/20240309121129.5379-1-quic_lingbok@quicinc.com
Signed-off-by: Henry Zhang <henryzhang62@gmail.com>
---
 drivers/net/wireless/ath/ath11k/mac.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 2661d2bc8..267daf287 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -8544,8 +8544,11 @@ static void ath11k_mac_op_sta_statistics(struct ieee80211_hw *hw,
 		sinfo->filled |= BIT_ULL(NL80211_STA_INFO_SIGNAL);
 	}
 
-	sinfo->signal_avg = ewma_avg_rssi_read(&arsta->avg_rssi) +
-		ATH11K_DEFAULT_NOISE_FLOOR;
+	sinfo->signal_avg = ewma_avg_rssi_read(&arsta->avg_rssi);
+
+	if (!db2dbm)
+		sinfo->signal_avg += ATH11K_DEFAULT_NOISE_FLOOR;
+
 	sinfo->filled |= BIT_ULL(NL80211_STA_INFO_SIGNAL_AVG);
 }
 
-- 
2.34.1


