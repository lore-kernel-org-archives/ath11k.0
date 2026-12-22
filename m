Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41912606A333
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 19:01:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sGUI9UgH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QAKiPP8G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xVJ4XUjr/AH+M5aStdLcr8zUflRc3qfU82uEUHYixms=; b=sGUI9UgHjGj3br
	nPd90xtLIeRtqfFTa4HLbcfkHjf56qEI6JbxtCIPxqMkRCRRNxuBQmEEmsRJAU8VnQNQfXIBlKNSw
	uynjZylgRZKbWtuLF49UxOOuYLW/pPr0ioEeOvPuuVv0/E+vqZLSjUoupeUapchyZmyeA1XCYSRY9
	6FrR9ZxMgPUY+hObzreHsnoCNw2Wq/uGRpWfv3IPKuAJQGZWFvgfS9yJ+yZmC1XJD+PmRImf7gpRg
	3GL9C4vySGjlpqDr1ikIOYCyOzBHdWtRXmPOQqDVuSXBg509s2W4uE9hG6ozLKOucp8QELq9INYXx
	tHqX7zypRy9bgqrt5GMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg57Q-0000000BKMg-46AC;
	Tue, 22 Dec 2026 19:01:52 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg57O-0000000BKLk-2uK4
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 19:01:51 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4f1378581f6so60256f8f.3
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 11:01:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797966108; x=1798570908; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xVJ4XUjr/AH+M5aStdLcr8zUflRc3qfU82uEUHYixms=;
        b=QAKiPP8GWOixHRSVSY6WSBsDcVNbSZSdOxi/yzvKJ9oyYoKL0KxLV0TxYNuQFwkrQT
         nKXPvY8XXoH6rOhGMDq3KXeem5GjwcOQ+bPqEmDCdZfuTQ20ft5yKnWu5++R5zoWDKCy
         cZ7gExBWKJyIRuwP9r5fOvUDIkDFQOQX2WWyWvuWfBRGhbgh6GHdYSWhawFc/606wi/q
         2bcV2iSOPKoRfKDAKynuTZ0JCJ2Lca5ZkMfwws2iwwq1nRE1D5IdWekDHmar1V8DZMhy
         ZrKH/SOro6pai1fyQtzLFj+YTTz8fDNOhotOzMMb+dupXu3WtOGpKXpf7H7ZaxRCMOeP
         BCng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966108; x=1798570908;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xVJ4XUjr/AH+M5aStdLcr8zUflRc3qfU82uEUHYixms=;
        b=Uf65nK8YuTEsd2bQ7ofB/4ZRh2ye/VXffKDI4I/29yB7/tvSRSf7LKJbJGhc3inybc
         8sNiiylLhnPfGEzTMWPpa8VwZOXZ8W/nhnrvOBTuA4REZduL7daQpwrsvEbBXE0pU/0x
         X1zatsDNSV1rF0t/ypoyjwgRweJOOj7nm08zMVy0LnsHu0UjLKje3muGM9Kwf8pRd77w
         ThHt/ccDBJrGrkfcPl2PYGny+tout/oGLFZ+COUFZMRYdotxeWWvBWwG6/tj7K0Sa0ba
         FJ6NRJEsmatI5zRo4xsaP7i30BJfAZmH1tVK8+57V9A4eZ6s65T77fWx8fuIhCcweA9k
         qVfw==
X-Forwarded-Encrypted: i=1; AL+hErHdY7jL0S0rBQYlq7MYusVLvybD5IAq6lflkOdhVJwAlRkGNQUXZI56tvgcMy5coxVJlGXzT5M=@lists.infradead.org
X-Gm-Message-State: AB4q+uFdNBw2dPobo0gTZjCwoakjoeL2/1vJDExBTC8P+8KgZF+hcima
	nTBPWUm76YTnES+iTY+oJvRAxcFMlZw74JDrlYsn4+8SZk2TdNYWdTno7vpsFg==
X-Gm-Gg: AZFdTZeSKFUFzrdu86yOfFlZ+bDw2aLrlngmCIN39pps5p8JCAVXxNyXFKsoifW8glw
	dLusLTHfg+6PMFIvCuijE8pylKpVGf7Z1/czToQZwJtxbFWycaaTAawYX/Uhu4WsLw+19xBKbcm
	clqgXp6uAoC3UTmZ7xPqAxyXSbZwX/ZUX6mnWtPRBWZdHIw4PetLDD000Jo2hRHe6Hmbi/P61NO
	P2f2TtsXw+ZTYeuXKBTgBdnSNlXVMPu4iN3wn9gbzU7g7Il1bOIjEbjA7XzjzYS+n5F/R9hssud
	Eovu2ka9A19/cQ2PeOK3w/t9jJJ8AcHwShN7Zet9uoN7kOFiAQGuYYutm501q6lkOfVmD9GOy/0
	atpErnO753KnxZOZ7JLwOJf0OxxQcazj9XRuKWv84UfolexXQ4Tg2s0h2uLqGcT5nSTkFPw0f9B
	9esR4YHOoOfieDwcYglEzlIdRv4y/BkQ4aeeF6bB1iAnhVG9wedEt6Nq3BLAMu0w1ek7L6YVClr
	fS6uTz0epub4YGu1XBWMYgb2+LHdI9AG2XzrvwkNstb6O2z5La/9ECgDk0w82gH1t2OcfvK1gsH
	2u4xyTIcv878t0/oJJmNxbY5dbEFS960jg+AZ5s9HN590ErWKvo+AxqrrbIms1QQXB7TJwbGUPR
	G/ZiqxmhvBWW99Mi+lvIvLT2GFt/CCZXjS4tGtMm/HqnaoHLreh3N4lD3
X-Received: by 2002:a05:6000:290d:b0:4f1:3c9d:5b9 with SMTP id ffacd0b85a97d-4f13c9d084amr1615725f8f.3.1797966108194;
        Tue, 22 Dec 2026 11:01:48 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419895sm23877244f8f.22.2026.12.22.11.01.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 11:01:47 -0800 (PST)
Message-ID: <6dbcece8-6711-4833-a36e-d85e5ba1d763@gmail.com>
Date: Tue, 22 Dec 2026 21:01:46 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next] wifi: ath11k: support system suspend on WCN6750
To: "Yu Zhang(Yuriy)" <yu.zhang@oss.qualcomm.com>,
 Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org
References: <20261208-wcn6750-suspend-pub-v1-1-79920c899cc8@oss.qualcomm.com>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261208-wcn6750-suspend-pub-v1-1-79920c899cc8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_110150_760673_F9B422CC 
X-CRM114-Status: GOOD (  11.72  )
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
X-Spam-Status: No, score=-4.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I tried this on a Motorola Edge 50 Pro (SM7550, WCN6750 hw1.0) and
resume fails here. The base is v7.4-rc5 plus SM7550 support that is not
upstream yet, so the wifi node and its "wlan-smp2p-out" smem state come
from my own board file and may be part of the problem.

Firmware is WLAN.MSL.3.0-00417-QCAMSLSWPLZ-1.55783.10.

Without the patch, s2idle (rtcwake -m freeze -s 25) suspends and
resumes, and the station reassociates afterwards.

With the patch, associated to an AP, two runs out of two:

  ath11k 17110040.wifi: PM: dpm_run_callback(): platform_pm_resume returns -110
  ath11k 17110040.wifi: PM: failed to resume: error -110
  qcom_q6v5_pas 8a00000.remoteproc: fatal error received: cmnos_assert.c:400:Asserted in htc.c:_HTC_PipeSendMsg:1544
  remoteproc remoteproc2: crash detected in wpss: type fatal error
  ath11k 17110040.wifi: failed to enable dynamic bw: -11
  ieee80211 phy1: PM: dpm_run_callback(): wiphy_resume [cfg80211] returns -11
  ath11k 17110040.wifi: failed to send htt version request message: -110
  ath11k 17110040.wifi: failed to start core: -110
  qcom_q6v5_pas 8a00000.remoteproc: fatal error received: ceosal.c:684:Error Fatal called
  ath11k 17110040.wifi: failed to reconfigure driver on crash recovery
  Unable to handle kernel paging request at virtual address ffffffc0831c5090
  Workqueue: ath11k_wq ath11k_core_restart [ath11k]
  pc : ath11k_hal_srng_access_begin+0x8/0x48 [ath11k]
  lr : ath11k_ce_tx_process_cb+0x74/0x1d0 [ath11k]
  Call trace:
   ath11k_hal_srng_access_begin+0x8/0x48 [ath11k] (P)
   ath11k_ce_cleanup_pipes+0xec/0x118 [ath11k]
   ath11k_core_restart+0x64/0x174 [ath11k]

With ath11k debug on, the suspend side is fine: WoW is enabled and the
last message before sleep is "ahb device suspended". On resume the
power save exit is sent and nothing comes back:

  ath11k 17110040.wifi: timed out while waiting for wow wakeup completion
  ath11k 17110040.wifi: failed to resume hif during resume: -110

and the firmware asserts 0.2 s after that.

I think the difference is in the SMP2P entries. The vendor device tree
for this SoC (crow-cnss.dtsi) gives icnss2 three outbound entries on
the WPSS edge, not one: "wlan", "wlan_soc_wake" (with an inbound entry
for the ack) and "wlan_ep_power_save". My board file only has "wlan",
like sc7280. In an earlier experiment on this phone, with the other two
entries added to the DT and only supports_suspend set, the same WoW
suspend and resume worked and WPSS power collapsed for the whole
suspend. But with those entries present, data traffic stalled on most
boots, I assume because the firmware then expects the host to vote on
the EP link state (the ICNSS_PCI_EP_POWER_SAVE_ENTER/EXIT messages)
around register writes, which ath11k does not do.

So on WLAN.MSL.3.0 this seems to need more than the "wlan" entry. Is
that expected, and is the EP power save handshake something ath11k
should implement for this firmware? I can test patches or collect
other logs.

The oops after the failed recovery is probably a separate, existing
problem.

