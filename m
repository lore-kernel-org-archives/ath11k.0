Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 875B2606A327
	for <ath11k@archiver.kernel.org>; Sat, 26 Dec 2026 20:35:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eGrBpZBo;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=VjPMe/37
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Content-Type:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jGWyGYD6yvTqJiNuNXQWJT6lsaJ87kBJZ5rH/St2oRw=; b=eGrBpZBo8/hra+
	va+aJf26RIK7y+9taCjSLlSP4unQL9Gt9PZcMK4ASdAZosDDUm9nbUG/SnRsr8Jm1Wf9f79kGSDnZ
	MqF89Fk8S8sge1FLuaRG7CxKuDVVUpo2BSCYFHfgS0X/jCVawuMXaUqhdZZvL1UXQ776j1vME6AOv
	fYl3fU/+LHBCbMgTrSN1ZpJgfJ4GL0vZsoG5SQzPk82TxewzYQ1/xjEe4JRQjZ3no7rJwZv63NCw1
	x5CQ76FuGikCu0kJFWDdmkEFHh+lm/5YmOSwqbju2ZjFXIL+odLzVc1FusA4/8ORW/G4JgyZEWThi
	p6yF8+sJIeP9LtPjd07g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYUN-00000000BrI-0QMi;
	Sat, 26 Dec 2026 20:35:39 +0000
Received: from mail-ed1-x529.google.com ([2a00:1450:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYUK-00000000Br0-2Umn
	for ath11k@lists.infradead.org;
	Sat, 26 Dec 2026 20:35:37 +0000
Received: by mail-ed1-x529.google.com with SMTP id 4fb4d7f45d1cf-6d0388e5a53so6668068a12.3
        for <ath11k@lists.infradead.org>; Sat, 26 Dec 2026 12:35:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798317335; x=1798922135; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jGWyGYD6yvTqJiNuNXQWJT6lsaJ87kBJZ5rH/St2oRw=;
        b=VjPMe/377eopsUILngsxvCHXFiG6AGYcsKD3pesG2/VENeK2AWX2y5c3CHKFdYNAyF
         NzQ7H/Oc5NDFtLq3gEYpAOHrw/Mxy2FTXtTX0vO72xQwSuYy4X81u205kh8huRlwXYSg
         SBPDtnM0ySs0bYUVOyQtdQpkfyoE7BZzw1WH6q8Nlm9Geg688sxbiK2DiPrmJloOmT6Q
         RaLO5Lkds+eJFy87HMVAhcjSMK4c0R3LjrxW+ZvOsvG5dQZBNizRV4sxGABXwjjMTppM
         +lusU+w50FvJbjLnUtGKk2kyu9Oo4lIzExaslV67aekQ6UF/iTBukYErayyyqkSFg0Fl
         bjjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798317335; x=1798922135;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jGWyGYD6yvTqJiNuNXQWJT6lsaJ87kBJZ5rH/St2oRw=;
        b=raZHq90J4K5z/zUMn/Yn906htsn34Dp96cMal1noWQL1mQHflKj271OVGJdC951qHD
         5ujGt0uopy/xQyPbnulOYg8/h4/CD6WDSnaRNzhG7za0jHZ4oMiUHQ9SyaNVsMTDCrKj
         Z4kJB7zjbwIAUXk4+ueTR/oGFogqWNfx3jx11XzQD+tDSDU+NXisx9tONzfzlJS9ws1L
         wlTus3sPGK6Mk7qxzUctipOukgVjIUncAxreJDoEvu8hRyz+vvzfsVc99lWbFz0QaTFT
         duPlDz7FpY4sa7zqbj2djoL43nDQL/80A7mGUwBXR+Cvds1SRZS4SMuUGRhUR201a4Ss
         fhnw==
X-Gm-Message-State: AB4q+uF5D7rAAN/fR1OlPhMz04slPVW1JWMlIQy42DIXiV59Nc5Iw1jr
	2TKfcOKFtFLg6+KyNnFD2vz/8eww/H2isoO5ufci+u3NLdzbCIjzLzQDCkyDJFanDQ==
X-Gm-Gg: AZFdTZdTJVaeulvmsHpUVHNG5pAhY/jxDcZ2NuESOGwAbKFR6Z3DiT2d93Lxd1Hp/97
	D5ryvJ1e+w7g58jBTGg0XmC+NQIKstMrJJc8GjsjFLxHWAbujkUt4cL5M7X+GihRJkQIjG0jfGM
	LlS3Cb0Dcg232p+yYTz0pUROgrvwA/IHgqdlySQOy+bmXwGz0k/QQXbGY0jYr9SNgHdk6JeQnyj
	cPk8JfjnrYy1e4GjbINVClzKqFEh8L8itAiiZghM35FtCMFHou4t+O7KAoJgVtcJDAa6agsYqb8
	OCnBC8j2a6pQAdsL25sBdJM0kj0mlaiLzi2u5LpQ8CXfiBDY4s7wIhi9GVp4JbmgdTJIcE5th/X
	79LellRWwwkRxeKg4iIzO+EkWBh8KWdTHAB0Yi+sVFNGSBqWIi6QHo82w7z/lMfo4iOQ8bQ1Ri4
	CltF8Feswo5s5Cg/8CN4tHgQOZU2SJ+8fWgvyoHTO+CSM/WWCarW+25PMKLc6qSIftRgnRd9D3E
	6fwoTlK3KhaozUzzYzeXCmUzbsPsDqzE1dEEn1i10aRBRvBtfKR6wFOy5i8ac7NSRESZICzDcix
	zDW//KA4tkFkDQO/4mIqMFs706oVK1hX6tyrpvQX5k+nQXcnJdXKmY2yOCfJTpQUcVacuLsgeH4
	v1UoDZxMixD+380hYKkbtnhozGzJFiX+4vPlWUlFP3FATdDQsplBr89cudSlJJQEt3sETnpRluQ
	OudsbnL3ozOg9oOxc1G1XqCjeCnCxqs4FypZxhra7QIwphOONOdWHCAxBJEBuMTyRJBkWGs6acn
	RRHVYto/NOeBRe2XwLn0LAjIZHzNMKRk6v64mmFXh3FZjUmDOVcCeRljb3oiyIaR8I2vu2IP9G4
	HQce64dUbmckvIHBtPS0ZNjyqd8vaVBefSduMY7VZpWLeObEQE49rnoXlAq5nvg8DLN9HOiIVTh
	6JRNG2+lcjl+y1ciplrYB
X-Received: by 2002:a05:6402:42c1:b0:6d0:a9ad:5d09 with SMTP id 4fb4d7f45d1cf-6d2ffda416fmr10156796a12.39.1798317334670;
        Sat, 26 Dec 2026 12:35:34 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm4266202a12.18.2026.12.26.12.35.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:35:34 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org, linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next] wifi: ath11k: ignore the PPDU ID format indication
In-Reply-To: <20261128172827.1168404-1-julius@bairaktaris.de>
References: <20261128172827.1168404-1-julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:35:33 +0100
Message-ID: <20261224-07-1225270-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_123536_649930_A895690F 
X-CRM114-Status: UNSURE (   4.28  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 28 Nov 2026 18:28:27 +0100, Julius Bairaktaris wrote:
> Firmware WLAN.HK.2.12-01460 on IPQ8074 sends HTT T2H message 0x30 each [...]

I withdraw this patch. Too many of my patches are pending. The fix will
come back as part of one bundle.

Julius

