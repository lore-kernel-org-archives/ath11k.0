Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C15D606A31F
	for <ath11k@archiver.kernel.org>; Mon, 28 Dec 2026 21:58:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0Vb5V37k;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=kF50/u4p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WvoTAq1wqValQGl97kYUOoe+48wzWbdhKuCvTqGAdbk=; b=0Vb5V37kliWxhV
	vgoowdSWCWtD0UEzgXgRSexOVH5IxbDNxz69hcD7s8nBgcrcUtdkCVYJwT6k3M5ocE7wR0YzUiHRC
	z28MS1BDQZ8EEMVaGcMlYd5oLSizTBFs8hgz1MM9Bd0yJzB3BDH/EAYUyKiwHCaaG3rG4THCKyaU5
	97SX9szzDTNXTVIU8XSVKEzFjAB0yHZ8N/9oQ8HYCq/GDY5GZsPlZ+fD7jBNUs/BF773I3eKn3+iF
	fr6Sttm68WQhZMyMBEEFh6x7PAOGKrWpUE61cokvufE/EsNSZ4fjGZS9mPXXu2JLD8dKimMlYnMgk
	wVFoqYOmJrZaEndRbMRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiIjf-00000002wMc-2W4I;
	Mon, 28 Dec 2026 21:58:31 +0000
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiIjc-00000002wMH-3ayQ
	for ath11k@lists.infradead.org;
	Mon, 28 Dec 2026 21:58:30 +0000
Received: by mail-ed1-x535.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so6716309a12.2
        for <ath11k@lists.infradead.org>; Mon, 28 Dec 2026 13:58:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798495107; x=1799099907; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WvoTAq1wqValQGl97kYUOoe+48wzWbdhKuCvTqGAdbk=;
        b=kF50/u4pAFzDf5Rr9fCzaBhgmGGArhr4EcO0DDZVwQSWBT/Ud08NvnLRz4eyRz7k03
         W/Y2JbA5/VCSVBYPMItgPD3l+/Y6YfNzBTIrovcH8n98/d+MGd3cLquNtB54rmuplttv
         wcWGkNHnHirp5wOLHWvrQoY6NcEYfydd1KYiYoZud8emae8jTPKNG15Wc5WgP2I1XFXx
         eD0sArJDXHfjf63Jyzp/NPPWcpGXVq3YRqdmlMxZXEkCk69fi7G+0RqZJfrLhQ78hEyv
         KZ1ChOoZNMq7NSy2AwNqCnZCmcBx0mR61sw3U4zYhMe8sdFIV7x8KBsN2hWvB09VuikV
         kFPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798495107; x=1799099907;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WvoTAq1wqValQGl97kYUOoe+48wzWbdhKuCvTqGAdbk=;
        b=IREBS77vQ4Mhs95SYeHjs1GsMezUdsAe3he10TKuAC7QyUQQhBa05G1WeA+LVBie5e
         B5oKDQ2hdOS/CiYCxComfZUw1bowI7XK6rnbq1vGpxVFeN92XuUw6zkhn7F9gmmwzEya
         Uy4hKD8I0bMvrC31hYtkWDCAzTAMarNwpu/Fpdk0uJaACDfO0T4dKnyOa/n8CdDJuMCu
         3GAT0I6hbtzGj2VJ7j+lezLr2tZMK0D8KlgXDkNevvgvAiR40wjto9CduYV1w4LoyGEZ
         ovRWofhxEj5k2GA+aGHueDbT5F6N/LFQ3pk/nCIzFfvM+TbL4eyTbta7p71/82+ui7i5
         WXWw==
X-Forwarded-Encrypted: i=1; AL+hErF2rdgRxlE6FE/yTMBv+N0Abnq0py0JM/J17WgSs+hheurHCgpbnLmckFCqRGHfh6szaAYvpVc=@lists.infradead.org
X-Gm-Message-State: AB4q+uH/Yn72Wjl29+IjquIP03mredEjAXxAGD2Xc0HmuPiAOXQjKC/3
	n5eN3XBRAjQ0HIDpBDfMfiWdU1ZmJwbw5xkQbXQKLrOe8CxmI7+2DnME9IGg2xMasg==
X-Gm-Gg: AZFdTZdFR+Z5fFxxKDT9LGHnSnOlBzMaE4tStVQ3V77p1zwuCMU1s1soXGOhyPhcXWz
	NXsyUpS108IkV1K//ltIedu+90t+qnHQRy6BBibiibLFop7k6yEAehtrgH46Tx1fVaZC6ga9Ta5
	N2gRCFF7o+waZTOAY+WzvyuW0KIp+tkCBVy6/mugPEcIwWAWzqcuf+jj4McfWBmwfNSLrENgzZy
	mWw3zaylkAgWH/Reugvxaxi4B6D8a7qNJvua5JnlPU0kSeYVkfpXFVn8XVM3vVnREH7FAC6y0FJ
	zb08KXOsEdHeTg4o/8qREENnAnB9b56jSKTE0Rhcz83LXkNAxUPxpxh0DHXrMvJ5g93xoYYg2kt
	D76w1VEUzxP4WNkawvXAmXAi4aPYeJzV/auQvgRMG9B2z6W5wYkbFwP9K7Sp+q3Ml8J6rEztAez
	WqOmctyjSYLSNYpms21PckRdAaEoEFeIypkS0EtAfWzMOShRZkZWDonuADHD6pdpljgi2yRYzjD
	sVvlOHromMbZtPUC6Tf/l7i97jq2t5R0y6MEkTvhDnBHAgIzKpLNhAWfJE85ENoD+eHnZT8uRY1
	m43l6YwCJSAsXOz6SQn0vVKx8vZCzvKb1Y5Bf7zO+5+Cec8WzhUCHi1ng+Iw0JUDhMCfD70tamf
	PLnANXlVyWDhw0sGo8krLgFJ9HHtRTpIhaP8/OL1+ZHbSOlH32sDrosMUEHmgn6uAZWS0gqkF4A
	u1i5ZIjjbBhgKi2bBhwwujcb99tEbSUCu+dyo37XINhDv8JnM4w3mRIrvy4S5WiB6ZDT6XQLvmF
	enaQYZxLFpmcqKhR4EzqEd/GdDXhm8drG2erDGq+H/IEWhnVpJtWUgckrEpEdClUhC68xWyiiDb
	Zx4+rcjjAiE9rTB9TQMiHr9e1zhGwro9DgbsxLZqpFc06ZvRfCsJN229GBgslrY=
X-Received: by 2002:a05:6402:2410:b0:6d1:c8a5:cad1 with SMTP id 4fb4d7f45d1cf-6d2ffda14e8mr10810376a12.26.1798495106790;
        Mon, 28 Dec 2026 13:58:26 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513d76.dip0.t-ipconnect.de. [217.81.61.118])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d1b2e7dc0asm6767856a12.27.2026.12.28.13.58.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:58:25 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: christophergriffin05@gmail.com
Cc: jjohnson@kernel.org,
	baochen.qiang@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	jeff.johnson@oss.qualcomm.com,
	linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next] wifi: ath11k: set the country again after a firmware recovery
Date: Mon, 28 Dec 2026 22:58:24 +0100
Message-ID: <20261228-ath11k-country-dfs@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208-b4-ath11k-recovery-country-v1-1-3b7971706f24@gmail.com>
References: <20261208-b4-ath11k-recovery-country-v1-1-3b7971706f24@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_135828_919063_A469BAFF 
X-CRM114-Status: GOOD (  10.88  )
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Christopher Griffin wrote:
> Keep the country for both commands, and send it again in
> ath11k_mac_op_reconfig_complete() with the command that set it.

That is too late for an AP on a DFS channel. On an IPQ8074 (backports
7.2, WLAN.HK.2.12-01460) with country DE and the 5 GHz AP on channel 36
at 160 MHz, the AP did not come back in 2 of 2 crashes:

  ath11k c000000.wifi: vdev start resp error status 4 (invalid regdomain)

The vdev start carries ab->dfs_region, still ETSI, while the firmware is
in US until mac80211 has started the vdevs. Sent in
ath11k_mac_op_start() of the restart, before the channel list, the
country gets the AP back on the air.

> With the change the firmware reports US and
> then, when mac80211 has restarted the radio, DE and the ETSI DFS
> region for each pdev, and "iw event" shows each phy set to DE by a
> driver request.

That request takes the AP down again after a minute. It registers the
rules the radio already has, handle_channel_custom() sets every channel
to NL80211_DFS_USABLE, and cfg80211 stops the AP when its grace period
ends. ath11k_reg_handle_chan_list() should keep the registered rules
when the new ones are equal.

With both changes the two APs and their stations were back 90 s after
the crash in 6 of 6 runs. They are 9699992 and 9699993 in the OpenWrt PR
that carries your patch, please take them into your next version:
https://github.com/openwrt/openwrt/pull/26161

Julius

