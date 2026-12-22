Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0643C606A33D
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 21:58:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oqaO3iuW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=hMyD7uA1;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Y2bcVPgv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pk+uEaLXWxUsSLKPNypYrc3oAqNyGV9iYKZwAgMNrbw=; b=oqaO3iuWlRIqVF
	zvvYezewuuMFOI63soOmzlMhRklEKPGeKif3HFOETAecQHgTzdIW4/qQoS+PvqSjLerY1rBiHAIeL
	/jiiXJR7JiBYj4pKo9O6Pm3owJWAvwix1rWQeIeA0uFlp4C1zLub2zzORlNCtHMMoF8x+A6KuPhgA
	vei4Pu3tKEvoO5aZbfUaiGXQbQuXp75XJGWppvSsAe3roHJ9J6p/4WjdtU/+RD6II8djpG8UNTKkd
	q9YHpkwgBpYAK4UTm125r87XjVzCsCFzCrQG4Acz5O8nd21UL6hdaLxfSro/bzcLzwlUoDY5YFdwf
	5fzj/WwL9K6D7brCKx3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7rs-0000000Bfz9-2RaO;
	Tue, 22 Dec 2026 21:58:00 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7rq-0000000Bfz1-0gmv
	for ath11k@bombadil.infradead.org;
	Tue, 22 Dec 2026 21:57:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=pk+uEaLXWxUsSLKPNypYrc3oAqNyGV9iYKZwAgMNrbw=; b=hMyD7uA1pjejtFlVgbNQPXMp0e
	jBhV8gEhIeiBAJy6J1VQbLuRPItnW2EdgHcuoyyYsYc5XSObbOiQw/TzuwK6nNKRbo9lUqDBn0mzY
	93eqx6ioqoIxtPDDgDWhR+2gcTcjde11kwxKol8zyona0Qb7xsnIHDJ8UaAeOClmRMKaG0APWm2+j
	rMPdVduoWMCl+kMFForg9jciN0k3cMvXE57/ZcGv6IMigCcJY/ftgiv/eWJ5vzzk2POnun1+PFQAB
	X6niaJB5xbGCCxCLc7iIAIW5qyj+LbLpRJ5syt5X7L9ShGJiflpaEJ3wGH2lT158+hXuCTYUplBlv
	0jd2F3Zw==;
Received: from mail-ed1-x534.google.com ([2a00:1450:4864:20::534])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7pQ-0000000BggX-0lTq
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 21:57:56 +0000
Received: by mail-ed1-x534.google.com with SMTP id 4fb4d7f45d1cf-6d0388e5a53so1926961a12.3
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 13:55:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797976525; x=1798581325; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pk+uEaLXWxUsSLKPNypYrc3oAqNyGV9iYKZwAgMNrbw=;
        b=Y2bcVPgvr6Rb7Pg+XejNVW3XsyEIQdFiRFiKTtfeCBH/iKv6WcaMLXIMV1Y9vum9eZ
         iAKU6ZaUGz8504RHUb+Swt4fOFH1omUoWwKaYkF+uzxWEP6IxGHy7pUA7R+BGnZ8inuM
         jvIoa2aX9TWg+nShDNva95e5s5ni72vp8kSZjX3E7ERjpL9NzkPR/fZf/VMejqog8FI7
         PSR3Ef/qY9vPteZIDnq9LnC+DWubHwhtjrxOA0xE2NRXCv3T5dvMnzK/0adsbMsOOwbW
         jJlp2Jheh4fCy8S7BfevicL6+h1xopE68CCUcoumunKTTq+pGF00ggsyRWzQDH7Hz6pe
         bA4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976525; x=1798581325;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pk+uEaLXWxUsSLKPNypYrc3oAqNyGV9iYKZwAgMNrbw=;
        b=JZuQLa3gyiE5S6qLC7DNpmdfBQ5uOKEtvp6J4sPq6tAKGn7hWsjqCmX6W6VmAnhpsM
         jsulPmes4Tv8WjkBrC21u6tgmOibKKeAnY343nzAojn3COueF7JtqUdX3k5XoiaoBNK9
         /XUJqy5ykAH4Ppf5gwBfnhcfJC3creUQEOftRim8ZJYT/PAtKE92VGyrTy6L0ciNhDbm
         kmeV+F2VWDmy4Hrdc0aVpr1Uj5RuyvX7aab+urNV31z8BLYf5jd/CXC/bnxLGapKexKP
         qBUHgX7T8mEKUZnkCdj0KFmTXdgkggMRffXsW5eOkdC8rRNzRT7VPXngorzCjTJvcLGt
         UHBA==
X-Gm-Message-State: AB4q+uEuCEXesFtoEuRWfezW67MeQdaTho4AlvTi3bB5TlnZiQHREKBF
	a07Bqoye0nw5tZn6MZwBH7dFZByBUrfSxS2OQGcyRlvJ/+9quEe9Q+fD8CJGY9R21g==
X-Gm-Gg: AZFdTZdArI6w62GdH1iLwA67v4zWO1GSytarVpuACyjW3T8PgmnNfWmbYlq/l8PThN7
	Ush5rHGfUMCt9LdBS8L/k+VLb35agkFX+sFIi3062DZ77KIU3jMLAGJByz7S2aSejvahx/e3CKl
	43vBtqq63X6OjOg3P4Nbk7tJz6OpaAsajsvrVLr6tNWfTIdicEqAKb2Kynkd/BrCaP80RsbSzjj
	HtQoOkqTE9PodPP7EfyRQqwKtAW1qQny3vnOLWmJmcuTYDlyzbMI/JaSMPCs0Qmk3kK2TB6qCxX
	CVMpvs9Cci6ri0wQuTxDpcNAM2OWPiXt2LNL+oD7eSGAKzDv+7PrY1a2VZAagAkTHXlHq9I5ziQ
	R4x9rncxw6kU2xmWoB5cvtH055n7aoLvef6QZS2svJOo0Ap5pIjyh3v3vk6uJt02UY2d0Wbyeg0
	PDYmU+B7FC/MeJfiCrjYgwNi7q3LrUZqeugppLrtobgyok9xDMjNYD9dz+XDUAmNwRIvC2dJ+M6
	1KE4O/mUv2Xq8WfRdXRsHwcO6mS6/IL0NOys0a9lBctAt4Ci9mS0RWmwOVxMf79ulu2exbRl8Yf
	e3EGln5TPsfNqIjQYzcENpMiEg7fFYgvZDEP/P5YP1YkikuRXT2LgYRHSn5AxjkCjA4M+Qa9fi8
	KZFjXYvyAH4sSmBndog0bvVS0hZSSdlDAgDYfU0CXiamGFcVZfr+H0vwpUqBayS85rbNOqdVGqS
	reGK6iU+WQrHNShWEhwIrc1xTgvOR1lxLJTBJTvd4G40+2Z5hAZeihOj2z9MJGcjeZ+8UDoBm9s
	tHmfvc6a+gNlQOtNwnKIjArp6jRx9uGik25FwCcsAFk1BjfXXizO37rQYwy66nVNaL6F1+Gj5oK
	/MTHJt10lSmwejOwe3UwPKAI5b+EZaCKodTHvLKobKO8tHvtfl0J
X-Received: by 2002:a05:6402:2353:b0:6cf:f1d1:f9eb with SMTP id 4fb4d7f45d1cf-6d30055aa9cmr2082130a12.44.1797976525196;
        Tue, 22 Dec 2026 13:55:25 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm2051375a12.16.2026.12.22.13.55.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:24 -0800 (PST)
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
Subject: [PATCH ath-next v5 13/15] wifi: ath11k: keep the cooling device across a firmware recovery
Date: Tue, 22 Dec 2026 22:54:55 +0100
Message-ID: <20261222215457.2646267-14-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222215457.2646267-1-julius@bairaktaris.de>
References: <20261222215457.2646267-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_215556_015340_5B050B7D 
X-CRM114-Status: GOOD (  15.44  )
X-Spam-Note: SpamAssassin invocation failed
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

ath11k_core_reconfigure_on_crash() unregisters the thermal cooling
devices of all radios, but ath11k_thermal_register() returns early once
ATH11K_FLAG_REGISTERED is set, so the recovery never registers them
again. After the first recovery the cooling devices and the phy's
cooling_device link are gone, and ar->thermal.cdev still points to the
freed cooling device.

The next ath11k_thermal_unregister(), from the second recovery or from
driver removal, passes that pointer to
thermal_cooling_device_unregister(). With CONFIG_THERMAL_DEBUGFS,
thermal_debug_cdev_remove() takes cdev->lock in the freed object. Without
it, thermal_cooling_device_exit() only compares the pointer with the
registered cooling devices, so it unregisters a cooling device that was
registered since and allocated at the same address.

Since ath11k_thermal_register() is a no-op during recovery, the cooling
devices stay registered like the radios: do not unregister them in
ath11k_core_reconfigure_on_crash(), and unwind them in
ath11k_core_pdev_create() only when this call registered them. Their
callbacks do not reach the firmware while it restarts:
ath11k_thermal_set_throttling() and ath11k_thermal_show_temp() return
early unless the radio is in ATH11K_STATE_ON.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Fixes: 50556081e09b ("wifi: ath11k: thermal: don't try to register multiple times")
Tested-by: Christopher Griffin <christophergriffin05@gmail.com> # IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146 (backport to 6.18)
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index b3ae8cf17c237..9b04d4054b348 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2073,7 +2073,8 @@ static int ath11k_core_pdev_create(struct ath11k_base *ab)
 err_spectral_unregister:
 	ath11k_spectral_deinit(ab);
 err_thermal_unregister:
-	ath11k_thermal_unregister(ab);
+	if (!test_bit(ATH11K_FLAG_REGISTERED, &ab->dev_flags))
+		ath11k_thermal_unregister(ab);
 err_mac_unregister:
 	if (!test_bit(ATH11K_FLAG_REGISTERED, &ab->dev_flags))
 		ath11k_mac_unregister(ab);
@@ -2343,7 +2344,6 @@ static int ath11k_core_reconfigure_on_crash(struct ath11k_base *ab)
 	mutex_lock(&ab->core_lock);
 	ath11k_hif_irq_disable(ab);
 	ath11k_hif_ce_irq_disable(ab);
-	ath11k_thermal_unregister(ab);
 	ath11k_dp_pdev_free(ab);
 	ath11k_cfr_deinit(ab);
 	ath11k_spectral_deinit(ab);
-- 
2.53.0


