Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFC37606A32D
	for <ath11k@archiver.kernel.org>; Wed,  9 Dec 2026 17:19:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=303XS27d;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oMPVGmv1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=97Q8Zl+Y32ZHu2geqNvDzoY8Ixiaq0J/dCnlsBiaaCQ=; b=303XS27dMpZRR8MtyrHzrKVCtl
	8qbPGQCfUTolPnzhv1kuYxY9CFqmAQLqb+6XdAdXjRm23/YHKlHiOW4UhX5nCef5tPGwnGwg86ZzC
	8LQ2AdGKb9qV6IWLKyk+BItpmm5fq7AgQrsVBl8OWYRczEgvgI6flXXCRFDVyg4USjgs7mXGYwP7b
	qMTsGVg7T0LoWbD6U50Lv3hS5vrFL0vDxvv+uo5veMIa6A2x+CdwCukPN87CGOsO7XNYOLZe3qUUo
	f2b44fz+lQGhhEh2AmYiKagP//Hs4Gqmcc/4KKvCkhCtCl6xWZN/2hojE2DxxRtAN6Ff5AaakeKL7
	y9UnEl6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLJn-0000000CoxZ-3lOa;
	Wed, 09 Dec 2026 17:19:03 +0000
Received: from mail-ua1-x92a.google.com ([2607:f8b0:4864:20::92a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLJk-0000000CowR-2uWE
	for ath11k@lists.infradead.org;
	Wed, 09 Dec 2026 17:19:02 +0000
Received: by mail-ua1-x92a.google.com with SMTP id a1e0cc1a2514c-97ca72f2cd9so534059241.2
        for <ath11k@lists.infradead.org>; Wed, 09 Dec 2026 09:18:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796836739; cv=none;
        d=google.com; s=arc-20260327;
        b=Mnlrhf2u/2b2WFmDGcxRVFb+B5Htl8TGDsRrJKfE57C7I9/bK62uCVpI+FwZQj+uXR
         qqApAFteGQczn+FFEEEwmdExznyglOtbbWKSDiL3Wzv2Ts1893+I+gTHmeW5QwdQb7bF
         7zs7SEGeOUsrdmROH/roEs90KqEfYKPT7h7zkYgfy0SJgxGoQX225vtDWD2jbOSewnnY
         rckL3LZVZU4EEne5fXuNraj5NvvHTDgYjRyv4WKGoyaZ+YpeIp1g7yaaU7zZhvemO53+
         8dBEcEkOwAdoM5tIotSrGfc2y15EMFihYk0xlPRz39z5Pg1mA3aKw+zYhzq3wZ0L7ixS
         ibxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=97Q8Zl+Y32ZHu2geqNvDzoY8Ixiaq0J/dCnlsBiaaCQ=;
        fh=npW7mX5rVkzyjHkpiwAmO44Zr6Pd3UHovTstVdmiUAU=;
        b=SrwF/8G3Eo6vFGf+LCkk3FgOYqB/ua0Zl0gcwj/nLh82k7TmNJUeSh0okaXBIVKL5x
         vFtdUs/D965HUmzB+O+uB3FfocUVicmfVAwadn6MtmnRJB+jku8ITgPG/npEuheTFxts
         aTr5ebwhvaEmI1sMvWE/b98uX1HXYPloFD9DKbx4czguaXHK+6A7DKo9b0Eoc8V0Ar3a
         BPm375chgYrOrSVyieCzjmI1r9KmDxAgfKtTBBi5JInsfMR1/TenNJ2KJMJlndGBs+3q
         2nI9mGNp75sCUzd37yY9jQibWdLKVtMw88Ae7GKahuRF/hK1O6bGMe/adyetjrXNjhsS
         BZTA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796836739; x=1797441539; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=97Q8Zl+Y32ZHu2geqNvDzoY8Ixiaq0J/dCnlsBiaaCQ=;
        b=oMPVGmv1ibVKwhK1VOyFg9u+a8f2MMYIe/enetftdY9XxDvIEiEf3P4EphjemWH4mn
         3ANZnA3yDRRZDAlOpxa8ALs7lzrICYg/9/p3DHva4h8KL19qs49JAhtXgPYRW4+U9yHb
         Z9TIWbguiTnOqRpqAwgwLe5L/5xjWih5iDgDQCAwT3hJ1J1xWWDQAiaS6rSbb+s59w+9
         o12whsxrqQ31q4Q6UdCNLbb6Up3fMxqDHdk/Elisr55V4L3VK1W+VFOIbw7EnX+xhh01
         gs6rX4uCeL0LzSFI9oAMYqMcWyQ5o1Nrh4AlSnqyaAvmSABaAAVJEf19fdGyw5RQZzM8
         V1XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796836739; x=1797441539;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=97Q8Zl+Y32ZHu2geqNvDzoY8Ixiaq0J/dCnlsBiaaCQ=;
        b=erQUqLc2cE613WQ2VTmsByh8bVOO6i1blkU4hX41Vncy6IkApVrUwU0567rW804spa
         edOqbcS7pKuby2e3c+aYV073D11Beg/JLjsKou0LTiaO7CLihxFWnbrKtOLTc+Ydns3/
         xS3kfRNRv61z5Q8JqEmLAI/jxKOPXeZYI8UE2LiGMfHDMDd2LHCWNmjDDqiZAk9hbC53
         Q77O6J8LP5x/VozpQXOaLUL7vHrQkBiURgtCSJMXn3+AhLGlcJONccB48IPoJGBVhEru
         bjILuBWy+y5s1lmoxT/FO5Ph5zJlluo7WP9du1Ks58ReFpxHFnXsrGNJDnkElfPjm8oJ
         YKEA==
X-Forwarded-Encrypted: i=1; AL+hErE61OAQT3gkx37R15rNhFUSpPp/w/v7FQJ8wS+8CS84AQyAaVaj0BlFXLiiIGF6y7UqyPYuBQo=@lists.infradead.org
X-Gm-Message-State: AB4q+uHBUztenD2D+XE+gsQ13bSQf8IpNa+T1drqscZhzmV3vb9fSZcV
	ZJUADx4qeNBt7eNE8Ke41mv+dPf6fYUzkYs42zQOBJe/tl0XfWmjHq2fcnyHNa32ld0jE3qqvwV
	TclZyqxJ1B+9omfuT58FYeQ57m9FaG+Nuuy2e
X-Gm-Gg: AZFdTZfCD74sP5dwXeF70O2WQ7j5I5sxIhQl5n5U4y8x4JC+0cCtfkEl0ufRhGOrz3o
	NOnXqyFqqx3wXT2RTsUZbd8TX6eZAYV3GXeozYLt7u/iyjZIkHZrdPpOtB3bxLcmEOCJU58D4Bf
	QoU0PoUzMTMBF2XOhG7kCLdwagzENAKcL2xOZw9DycPGlNOtEp3jmaV8TuRw4Q9TvEg0xzX8k1J
	ArXCdHUW6ZdP8Fr9AMXQ0L4CaS6CKFOB8wlmnUnGLhfz26bnQQubpnQ00BOORLyauqvbGqLaINf
	04lK+0zOlr2iKUh2LQDIZteo3Ffe5TstlhstU3oqdHme8417DtNhwMJW9XtPhAxvWbqfSmvsAsM
	AcjNK/wW+ZL9wiesQNhoecx9ASeku2JQHb5m5k2vKDl6w/SpWoUMQ8UfpNYqIBPFyw5OV8rntOY
	YbV0fmIUSHE7BDeOP2cA==
X-Received: by 2002:a05:6102:1610:b0:7db:ea6:922f with SMTP id
 ada2fe7eead31-7db48f27aa9mr1523429137.20.1796836738643; Wed, 09 Dec 2026
 09:18:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Christopher Griffin <christophergriffin05@gmail.com>
Date: Wed, 9 Dec 2026 11:18:46 -0600
X-Gm-Features: Aa3M54pWQsJuc4n8fLVZCQ9sdA4kwT95YY5knAad7s_mArbH4WUivO3C0_coZx4
Message-ID: <CAKobHXDVFkG6skadfJ-s8Ws-YpiO1c_GYQxapnQvJOoPReOQ9w@mail.gmail.com>
Subject: Re: [PATCH ath-next v3 00/13] wifi: ath11k: firmware crash recovery fixes
To: julius@bairaktaris.de
Cc: Jeff Johnson <jjohnson@kernel.org>, ath11k@lists.infradead.org, 
	linux-wireless@vger.kernel.org, fmaurer@disroot.org, 
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>, vasanthakumar.thiagarajan@oss.qualcomm.com, 
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
X-Bad-Reply: 'Re:' in Subject but no References or In-Reply-To headers
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_091900_747326_1E3EBECE 
X-CRM114-Status: GOOD (  12.49  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Julius,

this is the test I promised in my ath11k country patch [1]. I ran v3
on an access point with an IPQ8074 hw2.0 and two QCN9074 cards,
OpenWrt with backports 7.2 on Linux 6.18.64: the same firmware and
kernel as in Florian's Tested-by on 01/13.

What I applied: 12 of the 13 patches. 07/13 only changes Kconfig, and
backports writes its own; the Kconfig hunk of 08/13 is out for the
same reason (QCOM_RPROC_COMMON is built in here). Three hunks needed
their context adjusted, because the tree carries other pending ath11k
patches: 03/13 in ath11k_core_reconfigure_on_crash() and the ahb.h
hunks of 08/13 and 12/13. The added and removed lines are yours,
unchanged.

The trigger: usteerd and a management agent poll survey and station
data on this AP all the time. For the test a shell loop also ran
"iw dev <if> survey dump" and "station dump" on every interface, and
then I forced a firmware assert on the IPQ8074 through
simulate_fw_crash.

Without the series, the same day:
- with the shell loop: 2 asserts, 2 times a NULL pointer dereference
  about 80 ms after the restarted firmware printed its version, and
  a reboot;
- with only the daemons polling: 5 asserts, 3 of them fatal. Twice
  the restarted firmware crashed again by itself within a second
  ("Excep :0 Exception detected"), the host waited 5 s for WMI ready
  (-110), printed "failed to reconfigure driver on crash recovery",
  and 4 ms later the kernel faulted; one trace was
  ath11k_dp_rx_pdev_free() <- ath11k_dp_pdev_free() <-
  ath11k_core_restart(). That is what 02/13 to 05/13 describe.

With the series: 26 asserts on the IPQ8074 with the shell loop and
the daemons running, 26 recoveries. After each one the mac80211
queues were running, there was no warning in the log, and the
firmware did not crash a second time: remoteproc handled exactly the
26 crashes I forced. A scan from another radio of the AP heard every
BSS again after 25 of them. After one, six scan rounds in a row heard
six of the seven BSS, and my script did not record which one was
missing. The kernel log of that run is empty and the firmware's
beacon counters of the six IPQ8074 BSS were even afterwards, so I
cannot say it was more than the scanning radio missing one. 16 of the
26 had [1] on top with the country set to DE, and the radios came
back in DE.

One thing I noticed, not a problem of the series: in these runs
"pdev N successfully recovered" is usually missing from the log.
ath11k_warn() is rate limited, and the commands refused while the
firmware is down ("failed to send WMI_REQUEST_STATS cmd" and the
like) use up the burst just before it.

The port of the series to this tree, the test and this report were
made with Claude, an AI coding assistant, on my own hardware.

Tested-by: Christopher Griffin <christophergriffin05@gmail.com> #
IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146 (backport to 6.18)

[1] https://lore.kernel.org/linux-wireless/20261208-b4-ath11k-recovery-country-v1-1-3b7971706f24@gmail.com/

