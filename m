Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D1F9606A68E
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 21:55:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DeIiCq8w;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=cRAoZejx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VSK1AQC3qnoseQ3wM0uPdCxvgNa5q0I9yawaW0tHXME=; b=DeIiCq8wiod0Bc
	ZcwXMFsvbbBbipIQoinpisTbJA5pqWxJlO9C1QEg0sP4JjBLLe8+kCnOKaqmkuUygZOgKSXNz0JD+
	kplGahjMfVSCgDgtuzWWPYTqnQ0J3aKUlliAeEEmoz0GSJsTFfCzUrxFzhuXWnkr9Y+Tea4Om4rmd
	rF9tKQwkdEHW/xfuRS+RBj98xXb2Gf/q9jul0GIWtwtGCXsOHww6PW/uNOKsCU3Bkec1D4BeT3hVL
	e9ta3ZoMPkGZHLWMT7oEh9Tdz9yQdFrRTsnC1Z62la+t+ZiLLZFDmHvBcdyU+i6mGolxHcvoHm4X/
	tVq1+Ngb080HqOQysZfw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7pM-0000000BezS-3lOh;
	Tue, 22 Dec 2026 21:55:24 +0000
Received: from mail-ed1-x52e.google.com ([2a00:1450:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7pD-0000000BenP-3RcG
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 21:55:23 +0000
Received: by mail-ed1-x52e.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso1430899a12.3
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 13:55:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797976514; x=1798581314; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VSK1AQC3qnoseQ3wM0uPdCxvgNa5q0I9yawaW0tHXME=;
        b=cRAoZejxYxdYDSodt6hY7j+oOi37jgK4TtJqk4dsVjaBejUJnNM4RVtNBtvv382afh
         8WnKkPWP+HUYehvVBTsdmTQH9dkqloszX+d9LGGHmXDamd+Md737MCvqOcjZgahl6yIC
         SGCqTZEXt94mDMi07emrCCGM5ZOQSVbGr9LvnLd7q4CpPxhLnRD/+0T6dg2bdWLFrbrH
         ifSG0zr6kBFzcSTFwzGw3hZ9x4YRx5zRHbZsuCqLogytTCp3XPZ6aXibllwfcD0uHdAH
         m8MWx5k3+8LI5eWCGRU0+MaRZeKGXj4UPgVkWg/qBP9rRL3kj/X/nsUJOhsgRGjmGfX+
         IWtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976514; x=1798581314;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VSK1AQC3qnoseQ3wM0uPdCxvgNa5q0I9yawaW0tHXME=;
        b=UZGpPJGfgXOWke03ufCtE94cROuetzUQPUniU6bv3HKTggYyfQ3iqwYpXKk7wQy0ZJ
         YEDOPalru9yyJQGss5BBnZA38psSiRzkE26mo/fyYgm/EeRsQzU0P3F1di8XO0NQ878L
         NtatkJ2dvYkzmJBFgoE1XuLiwElx/HhcwcdZEZ+euncE4WL/euStFLEzCOgCdP4pAZ1m
         1klv5WECfsJQelb2TQDoda9GXhBFGuFU/YkB0rxhYMJZ5xRv+vevqy6D8/Y5R1s87vXA
         9nZDkUFP+M8m0GMKMIU3DSJUSrRZAnJK+5uBglqXIoYGN95jiVbxqUI578q59iPlt1eg
         D+aw==
X-Gm-Message-State: AB4q+uGOBdbkQgA7K7jFOCBejyU+ZanBJq11NGscfboLFN3Va0v8NcwR
	LKEjGMSuEdWVUSI3sPv253xNusjCfb7XrrV0fTkXDqDkXJBdK7E0n7X3AvPmooRR4A==
X-Gm-Gg: AZFdTZdZFWHJgK5BgCyTFSimfkwI5YH0UAhR4kLOEh6K4Bfm37JBX6IsHFoJDTxrh5v
	x4SIrfq8pETmjO93+/UG3Q2VNmkg8DB99FJA/bhpHovg3QVdIYlUTYtUWDsgtqGkJdMC9rti2XC
	gqFSbpSz3zmnZr1PTTPjLvm/JiN47s+YciJFXhuzMclOIhmptVAkF9c/18ccR+7ZgTLU9n7MRWh
	RC6btvZ+TF/JuMtvdgBkhOtVr734PV3U2qClZ0mkL/6kciWLXcYOzpZoHeNG9/psvPmgG+ugCr1
	Ep/w+4whlA7w3ZUiUYnyUof3afOhR2lFgovgMdjxQTgga/hQNZwIpq+ZGehnv+sDhaQe06sAf9l
	EwRfvb0ZgsDsc+7Yk5AgcqhivZxYHzG0CtbBD+qhElKytPaVWl2cMmBHCYa/Hu58cJjS1mvv7yE
	ClbDQv+EJD5FlMR99GxChoPFf4wSK0/J9+eHUH1Is/heZwYSsva/FoCi8i7IBNBPRmTSu5mn2tc
	XivbBKf0NhT1W3es2D7JrHWUsq2UTNFA+Je0fwyJQ0/bXaMPQn62Z4PHMSMKXg8V5jEsxLPomBd
	xbaOe5Lcy4nhYF6V5AGoN0gxpFxEOrY7/66GWzYl8pvTJTqcU7bmPoV6G/zTYHlWjnSHMRJb6N7
	POKMeC0sFFB76KfU6nerNn3BfdIl9nl+xHhmhkn5stXdyKmqYQTCwAC9aXrBi0grwt+aAQkZv2F
	L/VrkfB2sIdB8CixpZHXzjdi0Uu0aXItqC3cpYXnP2lmyVC5uB794/93CE0FNFjmk6xkHAS1i2n
	ggNR7KyugntHxpkCF8rGLzRLeYztOaXD+ZIePKFclymOoQRcCjlSDedKM78bkKrAjHK2tIw04EG
	qNlI+iEpFtn4A4kFt9Uew0419eZWFnM=
X-Received: by 2002:a05:6402:4598:b0:6cf:bb9b:a1b5 with SMTP id 4fb4d7f45d1cf-6d2ff5e4a7dmr2083833a12.21.1797976513881;
        Tue, 22 Dec 2026 13:55:13 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm2051375a12.16.2026.12.22.13.55.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:12 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Maurer <fmaurer@disroot.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH ath-next v5 07/15] wifi: ath11k: depend on RPMSG instead of selecting it
Date: Tue, 22 Dec 2026 22:54:49 +0100
Message-ID: <20261222215457.2646267-8-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222215457.2646267-1-julius@bairaktaris.de>
References: <20261222215457.2646267-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_135515_883383_61A956FD 
X-CRM114-Status: GOOD (  10.70  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Florian Maurer <fmaurer@disroot.org>

Commit 32ec8488d75d ("wifi: ath11k: fix sporadic WLAN initialization
failures") made ATH11K_AHB select RPMSG, QRTR and QRTR_SMD. Selecting
RPMSG makes it impossible for ATH11K_AHB to depend on
QCOM_RPROC_COMMON, which is needed to use the remoteproc SSR notifier
when ath11k_ahb is built in. Adding that dependency gives a recursive
dependency error:

  symbol RPMSG is selected by ATH11K_AHB
  symbol ATH11K_AHB depends on QCOM_RPROC_COMMON
  symbol QCOM_RPROC_COMMON is selected by QCOM_Q6V5_ADSP
  symbol QCOM_Q6V5_ADSP depends on QCOM_SYSMON
  symbol QCOM_SYSMON depends on RPMSG

RPMSG has no prompt and is selected by the rpmsg bus drivers (GLINK,
SMD, virtio). ath11k_ahb needs one of these transports anyway, so it
can depend on RPMSG like QRTR_SMD and QCOM_SYSMON do. QRTR and QRTR_SMD
are still selected.

Signed-off-by: Florian Maurer <fmaurer@disroot.org>
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/Kconfig b/drivers/net/wireless/ath/ath11k/Kconfig
index 99f625b82fe1d..2b608d4ed2638 100644
--- a/drivers/net/wireless/ath/ath11k/Kconfig
+++ b/drivers/net/wireless/ath/ath11k/Kconfig
@@ -13,7 +13,7 @@ config ATH11K_AHB
 	tristate "Atheros ath11k AHB support"
 	depends on ATH11K
 	depends on REMOTEPROC
-	select RPMSG
+	depends on RPMSG
 	select QRTR
 	select QRTR_SMD
 	help
-- 
2.53.0


