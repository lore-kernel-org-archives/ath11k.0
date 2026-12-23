Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D112606A685
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 03:01:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s7hcAYU4;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yfMIfsO8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=quiCgLJFCo7fRbw9hTlQ6Nd2+gz2oRGbnRh+7Oc/HGA=; b=s7hcAYU4CiMgDq
	y4JE7D7bPZ7a4+vFvWAeUhVyC7HZ6kdnvPEK8uWD3vAIkLSU/PUUF29FajYfRfM3LcRvUXrDVi5vO
	J7rlOSJvO8Ra7U2NHN0pKBsN5g43oj4CdseR5fNvH8vZouygokC0RtkQripOLH8VZhmS1mXLQWtYj
	OYtG3OQcwr2+5ZaZTLG9OH5dRRqr5w71MViZ6E7ro029pNLK4LbmwZ2vrg4AwBudSY+gIpgUcQ6BA
	PFvw3fu/NJE65OqlSz7IpgdplOREgLO5AuJ2KQkFGtHwWrPxDLUPM/kbbhDnO4RFa0aBVjUH34yCg
	+qaIr1ij69nvhPEQ0xJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCbF-0000000C0A2-0cBp;
	Wed, 23 Dec 2026 03:01:09 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCbC-0000000C03l-0GPW
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 03:01:07 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c559e9bf774so190151766b.2
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 19:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994864; x=1798599664; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=quiCgLJFCo7fRbw9hTlQ6Nd2+gz2oRGbnRh+7Oc/HGA=;
        b=yfMIfsO8rT29WTuubo78cNrNc69w/Oa2efgoJM5YznE77FF/UsY+bOaFJYh6xiVG1G
         r8PfjiXA0T9K1jK0oIrCFNTpIF842n7gnTl+kWJzzZPVJ+qXlfIxBy5CawWoUFKbUZz+
         6fIsgCRYI8s33jIRdhca0b7l6GhEU2gDHbTVltrFkhJfiTOBDJkdL95EeuziSbzqkbKK
         KeRFZJYMo7SPQa6iEEaA09eD7xIXvbqmeSshCakvUY2COyRN1EjV/O8zyEOTVpOZyAVp
         qApwKB7t6Pi1ha51hp88GERI/Uam1jpf3C6I5OF+Yv4Ahhz2qz7sgLQp3+BkMzLwElez
         1/qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994864; x=1798599664;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=quiCgLJFCo7fRbw9hTlQ6Nd2+gz2oRGbnRh+7Oc/HGA=;
        b=vZvX5V/Gb4KfArgzwS4xRhKLZ8lgW/E7oF8Uh0uwgl0ijchJF4bb5XNfqZ11W1MgQO
         lKQWkmFhh4/qXtHEValeUc+8Cxx2ErK3VJl6flX/EQpItyZ+ZsWZE+gr2fQYQhxFAdcB
         t0RZ4XJy9gTWBVPLOV4XfEq6xxegvacv+szTLNa8REQFMan7P3jTrevwNSYjLVR+9z+l
         4AC8KACK4aeLgcyAKSRtsGU6eQHHhleWDQEn6ws4NN0uLdhb7mNg+XbnU4KyqlxVZfJr
         vlQU0jHbZgwDN/Oi+kWwvPiWefJbKun81/hPAPO4Z9LXflWpz/P7Gn2+DRFrpcWB2VK2
         MMbA==
X-Forwarded-Encrypted: i=1; AL+hErFLVImQobVk5Y7ofOsEkq9V2j1qMNSJ7iTFPwPKecWytlPvw7vOOX2e5Df7EpoxOu7RhZh0S4A=@lists.infradead.org
X-Gm-Message-State: AB4q+uGMRxacsJdcY8eJ+3C2TeYNdX/EH4KO+HMxB1qPLTT9W58cNP8Y
	AxsI0teTFbTnfUfqawyn8c9wMUj9uAxYorgj3hwzaS5Oe+Do2rwdpJplGrUs0NK9Dg==
X-Gm-Gg: AZFdTZeGi3qPNDAM7VvjR8N2pIae3ZW55SNK/NGujNLWWnn9yg2THXKcODZwGbLaKvR
	lyqNTtnvJnbkv3m1hZNlUaZqvQUpZu+gKQxLIc/RUWZrFRDhaz/jEPgXfND0gOyavI2/7iqzZDo
	vMXrPTOCP4d9BwXEpWMe9OgqvUUI8lyDKXrdD5MZ0dYk/+SqrqYrVtS/fNYZaEOkC6eWrtiRhm0
	IQpkIEVLSYSX2xLOG7ng3yD5p9L9yfrETYWFSmk1y6tcNgugK0eQcyKaXbYKphewexITbMDaLP4
	0W1D0OObeBdAuyZlSOFEitR33KK34upragxgntdgi8tyEl26rsc6vo7e1BHRJPb5mmOXcYlNzJ+
	IgmqrKhXaXGNbscUoHhbN/K6/VSUmTc9ZVjJEQChe1OfZBzsqtQe4c6oPTvvxfXgHJi8QVKHh0m
	ofiTr5kr01lokXN4eCM0fT+sqvedreJ5ZtpWizpzwaKKYKqe8QKKf2ORBPwE2Zj53g69bD7PTlK
	P4VzmmqGOMPm8Gha3KyNi1mxZwpYggvVgdu+STBaAsr1dinw815EJarzrVS7A/i/j7N9gLq7KaW
	xCx36r2lA+sdVJGfSU5p/vZhCv6TSyUGKIIZkUhrg/SVrYzb87tnkbreBwRrItQ9pJEiHestAJx
	Y+bezcjxoDx5DWnJWTGWZ2KmD9LsBw4VFXXC0wQTYnBE+PuJcBRj2glvVsH1zZP33O36HDTWRm/
	jQIH7rPaIa7YziHqidhkFrcSh0lVWbuzyB5GrOezUUNeW1ghGJhZ2V+yrLCXGSaWa3NBpsNu1/Q
	WdttDB4fc00mIdPnaEZjFiKilpWMm/7OYH0NrpNKisjACiuXJVoNEPUmm18XWp7znQXUiGOcVtb
	oUX3tEi1zh+e3NyWOJL5zrBDM9jk+tK69g==
X-Received: by 2002:a17:907:85a0:b0:c50:6bfa:3235 with SMTP id a640c23a62f3a-c59ea82dbb0mr319875266b.45.1797994864449;
        Tue, 22 Dec 2026 19:01:04 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:04 -0800 (PST)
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
Subject: [PATCH ath-next v5 05/15] wifi: ath12k: clear the crypto flags of the receive status for each MSDU
Date: Wed, 23 Dec 2026 04:00:39 +0100
Message-ID: <d7e55770a9a5320ab808d6248b7c9aea95d6f993.1797994596.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994596.git.julius@bairaktaris.de>
References: <cover.1797994596.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_190106_126158_807A9A74 
X-CRM114-Status: UNSURE (   9.81  )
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

As in ath11k, ath12k uses one ieee80211_rx_status for all MSDUs of a REO
reap, and does not clear RX_FLAG_MIC_STRIPPED, RX_FLAG_ICV_STRIPPED and
RX_FLAG_PN_VALIDATED in between. A group-addressed MSDU in native Wi-Fi
decap behind a unicast one would reach mac80211 with RX_FLAG_PN_VALIDATED,
and mac80211 would skip the replay check.

Clear the three flags with the others.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
index e6590fddacc98..a7d27f28caa85 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
@@ -407,7 +407,10 @@ static int ath12k_wifi7_dp_rx_h_mpdu(struct ath12k_pdev_dp *dp_pdev,
 			     RX_FLAG_MMIC_ERROR |
 			     RX_FLAG_DECRYPTED |
 			     RX_FLAG_IV_STRIPPED |
-			     RX_FLAG_MMIC_STRIPPED);
+			     RX_FLAG_MMIC_STRIPPED |
+			     RX_FLAG_MIC_STRIPPED |
+			     RX_FLAG_ICV_STRIPPED |
+			     RX_FLAG_PN_VALIDATED);
 
 	if (err_bitmap & HAL_RX_MPDU_ERR_FCS)
 		rx_status->flag |= RX_FLAG_FAILED_FCS_CRC;
-- 
2.53.0


