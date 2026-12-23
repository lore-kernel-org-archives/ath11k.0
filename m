Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F9A606A337
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 19:38:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zRe30ixQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aSneJ/V2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MS+lFq6ieHa2lZ+UuuUd9lp/6TYyYYcJ0LL0MDPP5e0=; b=zRe30ixQ0Bo/dd
	cTQs0pgDr++409q1pMcbiG0sIsXc3LJu97sJoHiO8RDveaVOb+5XhbEHQV1mqD9Wn+UBSNpALWili
	78xjsQr8N/rZNArCpClV51y+iynPfGGDGlMBvxIKWP62FPCjTzXN0AJ6mIjkcCqPOVDayT2kMsEFc
	Yg91zuEtVIv/tb86b6rQByi5Y3LL/Y7YfGb625l55ztopgyV+tuIO/tAwZfoAo3Dfl1qAsRK51u6m
	lYAUbEFApdzYODh+16WeJCI5gprj64oq+SpgowmXPJxfvySLMybbe3g74aT+wERWuFIoKgW+9McuM
	/Fk9N5fzk624pO1dsVLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgSAh-0000000E3Lx-3xmz;
	Wed, 23 Dec 2026 19:38:48 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgSAf-0000000E3LA-0qha
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 19:38:46 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bdc2ff310eso1791015e9.3
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 11:38:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798054722; x=1798659522; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MS+lFq6ieHa2lZ+UuuUd9lp/6TYyYYcJ0LL0MDPP5e0=;
        b=aSneJ/V2GDCX6F0ryVS8SwJyOkUo1nnISSTtpgLMiYwrxTHcnFNJMnEnEVyylqLiur
         h7JAq/UTXOxSUyYfqyYSeVO6/YhCxnuS1BbK9rfL0+ZJTOuRemo+X/2J+vzIlQ/yJBSV
         zsQ6ud1TLrbO/Ppmt2qARloEuhEFXK4r5HDm+UtTIQkzNFhXEQw1n//rbg4k6tj+9kkw
         JlJJbtPBlLKub+bJhG6DtLGzZLBbndBGVOhVyGkXfznmVTSjQqDfJFuICNF5QEgklh62
         x3VlIrchLUnMMhOWP9u5FDqGGsuAVV8xlL2jN4MeZZyrj2S5Xl2LHi/IWdKprEgquS4F
         OsUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798054722; x=1798659522;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MS+lFq6ieHa2lZ+UuuUd9lp/6TYyYYcJ0LL0MDPP5e0=;
        b=gRpku2RBxzVNQV8Kjl2txGuT4aoGqr9sIflQhla+7uYwBNvOYTldauALuxw55aJN+L
         aNg5+S/zkYPgLpO4mq+Z+cyvpCuy5dNnZhdcxUUVZhU3kQJfbF7yN8FRJRgX99pkA5nM
         aCGRJDuRhVO01ZKRabJBMgev8Meb0qhQ/SFSbdlRjakqBAS5tIWEnWfAJ6jKMfRF5mEr
         mlr6fuWLxXuMrZoOiqTTfV+o2YzBnTi8XclJ3xPsbbOphd00brDhSqJMB5b4Vll3LjnJ
         7H5ZsJwD5b9SkQusYOqGDcLK3D5KVtjB1Sr3ph+QvkivPcNO8JkCGU+c8NfAdajzYriN
         mJNQ==
X-Forwarded-Encrypted: i=1; AL+hErE8V1+atvuSw/yxGCSQa/YPRdUA1gcnL39ZjN2HYiNyX8zv41iSEBq93njFK8XEKw/2XQ+8b8M=@lists.infradead.org
X-Gm-Message-State: AB4q+uEySsQ4S6W/izIqEzXULmE95GzHEP5pkvxkpx7XWnsmzVPBJiOM
	7HRrNENjb6ygSvrGxSSFWXtI1sQowo6tC+ZkPm1wuoenuNfp+NYOouGIO5QT6K59OPw=
X-Gm-Gg: AZFdTZfpb2ngVqOaBEbrxN8okxuyue7f7aqzAmKwd/5F8vxnM0jQZUHKMSN6o4WayOg
	3LoUd3FZ+EQO2R/QTL1LXKKq5M7dNXqRAXjuSCzQwROnKmWxxO9M5KAxJGoPdUQwwl1Rh/fNg7E
	awg4M3rOgbuYkpi3YT7OWNCp4B0LcRKJMgBqjws3jzxWNKdEtzsO7B1dfEao4jfIg0ECxLdvKsf
	S2w7q3i+4qdwt15VG4808sOOUA75+vIMxwW8MQl8rsPtCen0sK81vz0eQblY7jgqKFGglFQtxTp
	Va6x1rlyBukGes/kuBvf2MTR2VlBNEYxw6yKtrMQctqTGvVIXze9OflidJGAQpIkedhFNL18xVP
	23Od3nut4iiW8d8B8LuT0Z8TxLpDd2TKfFB9P5a0EBmryhD8GwhOUvlSga88yKOG2RZUNoCw/d3
	ZNaXG6CPFaoiKFL8EULlTgM669iGQ1jfR8HRsnk8gVG0c6VxfpecTpGdW/5O4ibLOxHs0Y8N3tn
	APNglzMHaTAUCcP1PTSKh6D6v6/YmwBF1kbLWAXaIeOl5tZ8b4+CPLZn64YWCS2bky+coEntMpZ
	jS4D3ZUna4rmvRFHEfjBHRZwUg7xxg8FEJ6mkX4m6sEjgL43gPy/ZEvP+1oCS9j3jSjtVn/1H4G
	3VIB/QEEuIm2s4D8Vfn95Ddka71mvT1H9pf4=
X-Received: by 2002:a05:600c:2188:b0:4bb:b884:7ec6 with SMTP id 5b1f17b1804b1-4bdcf80d573mr89921115e9.0.1798054722390;
        Wed, 23 Dec 2026 11:38:42 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm300373165e9.7.2026.12.23.11.38.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 11:38:41 -0800 (PST)
Message-ID: <b455ac0d-9392-4192-9cdd-22c48c86e872@gmail.com>
Date: Wed, 23 Dec 2026 21:38:40 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next] wifi: ath11k: support system suspend on WCN6750
To: "Yu Zhang(Yuriy)" <yu.zhang@oss.qualcomm.com>,
 Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org
References: <20261208-wcn6750-suspend-pub-v1-1-79920c899cc8@oss.qualcomm.com>
 <6dbcece8-6711-4833-a36e-d85e5ba1d763@gmail.com>
 <b09cf5be-97eb-4832-991d-d0e86b015967@oss.qualcomm.com>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <b09cf5be-97eb-4832-991d-d0e86b015967@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_113845_273173_9035300D 
X-CRM114-Status: GOOD (  13.46  )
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
X-Spam-Status: No, score=-9.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Your fw not from linux-firmware? Do you try
> https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/tree/ath11k/WCN6750/hw1.0/qcm6490?h=main ?

No, it's the one that ships on the phone. I tried the linux-firmware one
today, but it doesn't load here:

  remoteproc remoteproc2: Booting fw image lf-test-wpss.mbn, size 7734064
  qcom_q6v5_pas 8a00000.remoteproc: error -22 initializing firmware lf-test-wpss.mbn
  remoteproc remoteproc2: can't start rproc wpss: -22

Probably because it isn't signed for this phone, so I'm stuck with
WLAN.MSL.3.0-00417.

> Was supports_suspend enabled in this test? Did you verify that WPSS
> actually entered suspend?

No, sorry, that comparison wasn't a good one. It was the driver without
your patch,so ath11k did nothing at suspend and I didn't look at WPSS.

Good news though: your patch works here once I add the other SMP2P
entries from the vendor DT to my smp2p-wpss node:

	wlan-soc-wake-out {
		qcom,entry-name = "wlan_soc_wake";
		#qcom,smem-state-cells = <1>;
	};

	wlan-soc-wake-in {
		qcom,entry-name = "wlan_soc_wake";
		interrupt-controller;
		#interrupt-cells = <2>;
	};

	wlan-ep-power-save-out {
		qcom,entry-name = "wlan_ep_power_save";
		#qcom,smem-state-cells = <1>;
	};

Nothing uses them in the DT, they just have to be there. I haven't tried
them one at a time, so I don't know which one the firmware wants.

With those and WoWLAN enabled I did 35 suspends over 5 boots. All of them
resumed without ath11k errors and wifi stayed associated. Most were only
a few seconds long because the modem keeps waking the phone up, the
longest were 23, 47 and 62 seconds.

This time I also checked WPSS with qcom_stats, and it does go to sleep.
In the 47 second suspend it was asleep for about 45 seconds. Without your
patch its sleep count stayed at 0.

So the crash I reported was my DT, not your patch. I also haven't seen
the data stall from my first mail in these runs.

One more thing about my setup: I carry a small out-of-tree workaround for
receiving broadcast frames on this phone. I need it without suspend too,
so I don't think it matters for your patch.

