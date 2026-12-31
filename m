Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD545606A31F
	for <ath11k@archiver.kernel.org>; Thu, 31 Dec 2026 17:12:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mHLlmmYX;
	dkim=pass (2048-bit key) header.d=freebox-fr.20260707.gappssmtp.com header.i=@freebox-fr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=uL+fvJGS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ztbm0YugO9Ddx4VYpV7uczkjvYQ2g1dXBVJ9LKJkn28=; b=mHLlmmYXYbU8Bb
	aY9P7hU/vsO0rPGeGD/5zVt46AlrtEBdWblZ5WPRqdWCDwQy/VTcWlq9JUPh8r4Nd0Ntxn5L6EqC8
	w/P2CZEqJ1vkzoLKVuYQ4VA+MSKORnHUpDYHCzgeEspjUDLU17zujB1eIYAdptVysx+JGrOtIoRqi
	5z2oaInuYvikRZ5Ln4Xx0a3AtGmWwdQ/S07hj64X6Icyg6nX3quT3xC9hv9KvfCEBSSxzGW8UTcAF
	DwzyqRSKMQinENfEu6ndvg9akEOsK1tMdBSqhvpWF6TGin+z7nIezDry03/XD+KUKS/l3PJKCnAgq
	Blql3lpfvHn9qL+7X0OA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjJhb-00000000L3L-19dU;
	Thu, 31 Dec 2026 17:12:35 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjJhY-00000000L2U-4BsR
	for ath11k@lists.infradead.org;
	Thu, 31 Dec 2026 17:12:34 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4f151f8c807so5081067f8f.3
        for <ath11k@lists.infradead.org>; Thu, 31 Dec 2026 09:12:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=freebox-fr.20260707.gappssmtp.com; s=20260707; t=1798737150; x=1799341950; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ztbm0YugO9Ddx4VYpV7uczkjvYQ2g1dXBVJ9LKJkn28=;
        b=uL+fvJGSh2/ukUpZ2cTvho9l6VK2w5qxoVbWRdcwDfkpDrNOkp3vSowrrfHWXV5pif
         WTqph50HxS+Dff2ZI2QboLW0dZIew1wlaesdEel8eLT6PWzkZV//I80MuL8QxUoIAs/x
         wlQySHUv4mSaUhPIOcCnGoH4HOKVmWPgh+uxSBGKMrt2P8Mg6YMj5YesPLyBGUdQKPXM
         UzPLYZ9U3mGQfrLXc1TXL3ZN3WUChQJQDEMalABvjJVxgrT45+OlsS1IrdSI9pwr/+5A
         E/tbIbrb2yZlDc4pxB8KV826RSGtLv0BzgNOQ2O1w0K4zuszlswbLTcL1/LwWElHcVvV
         qsmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798737150; x=1799341950;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ztbm0YugO9Ddx4VYpV7uczkjvYQ2g1dXBVJ9LKJkn28=;
        b=w6dKp8SE9xJ4xAVAUBf/Lf+yjzDkcsRCEXKgSRKNJNzPPE1Ni3/jklLoGsrKJHrEyL
         EC+jeOEfsr4AYamrQd8xyZaPlgTvzhnJ83pULr5T4wVLJwHltJR8QGHljqkQJEa1dZMg
         5NhWY0bCFNWAWJca4BWO3YZK6zD6B9VWUvq7vlrmFwnz85Wh7RSdr9BEqAZWv5rScadl
         jkZVJW0An+F8g4+1J416n/oR53ymLzA9NffkWDT2b2rd0G6CR5uuMHMUhiSeNT9x2oBQ
         l4DEXkp0jpGWl3XdcUlUprb+M2pgYSt2wrp78GvYuDjMDJzVu9jrDIXCi1UDdShsvtm2
         6U/Q==
X-Forwarded-Encrypted: i=1; AL+hErGWlhufziM8HaFaDRCbVPP8yDC61G1QPR8yIFd3MBpbgPVMVOXorIfItp9L7O3QR/i2euswZ+k=@lists.infradead.org
X-Gm-Message-State: AB4q+uGV9hvuPvFRzzZldHANNsR5FunSmJIAxx50gIMSYHldWlVn4u0B
	96nRYFGC/ZAeVEQIlOJzXGIsaOFNmDQhwov1ShcxfnfLRwtSSsREmba9Qyg6H34r7Go=
X-Gm-Gg: AZFdTZfUDNwKvG4wznfobLJb94vk9xoUc6wZ9+aLbUR0CMOZAfi6CuC7TNnQSA/5kOE
	/JZ9lgg3ND3kiuz270NikcolNHLifCpYiWeqHhyJXn1wo3WkrdJg8pt0CQKIOKoq4Jg9TvHJ0+S
	ipZA9/wbLHp8EDhZGGAIAQ4FT1i2L2wwkSjEm4RaRpk4bWXm72IOOgQIvsL/Y3vBlBHsMAtouEe
	tYUHHwueijzaXybb11gW6xCZ9EzE2wDM1rpHy249MzFjy0vjlwXPZKg+Dyny+bskIfmC3uvyOdy
	Lu+yZeCjDzMJ3ibr1SFyKlAH/UzrHPmCl+pioUUb4RnFB+7Eqp1BxJSJjN6XYrWDC9O907qUfJg
	Vwvf4/norFrmxNxmM8NdEITtbdNoGq25TFmfaMoOtXIeduHEfMNIgsPitBF0Ud/z4GJ4XLMHwbv
	/E45/X6cdJBxwfLEXp5/BmZ5BSdF5UO92ThUsAnYsL8yyYibQ3JzsPYtJ7kJ02ve8nOdaMkMhGU
	rBDwLXEWoa1hoYuQLqeeje9SsAsmJgJiJAfzN7Z6DzcM5b1QSbZoKQVomtGFQa9MZKe62K9kH/d
	/0RGr2E6kZ2S2TSYtal0UEebNE/Os8WbA5/YJR49tKNU/UKfaB7XjtLEurNbxkJXvax7ujGpzXz
	nRwM3VW4=
X-Received: by 2002:a05:6000:420c:b0:4ef:a59f:69b with SMTP id ffacd0b85a97d-4f00e0e0c51mr44741326f8f.45.1798737150453;
        Thu, 31 Dec 2026 09:12:30 -0800 (PST)
Received: from [192.168.108.113] (freebox.vlq16.iliad.fr. [213.36.7.13])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd030asm76236756f8f.50.2026.12.31.09.12.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 09:12:30 -0800 (PST)
Message-ID: <32d4e4ab-5d66-43a3-bae8-95d7e0f09538@freebox.fr>
Date: Thu, 31 Dec 2026 18:12:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH wireless-next] wifi: mac80211: restart the RX BA session
 on a repeated ADDBA request
To: Johannes Berg <johannes@sipsolutions.net>,
 Florian Maurer <fmaurer@disroot.org>
Cc: linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
 ath11k@lists.infradead.org, ath12k@lists.infradead.org,
 Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>,
 Remi Pommarel <repk@triplefau.lt>,
 Manish Dharanenthiran <manish.dharanenthiran@oss.qualcomm.com>,
 Hari Naraayana Desikan Kannan <hnaraaya@qti.qualcomm.com>,
 Andreas Ufert <ath11k@domov.de>,
 Miri Korenblit <miriam.rachel.korenblit@intel.com>,
 Ilan Peer <ilan.peer@intel.com>
References: <20261231115241.1862098-1-fmaurer@disroot.org>
 <66e28f45523309dbfda4d9e127e250793a7b15b7.camel@sipsolutions.net>
Content-Language: en-US
From: Pablo MARTIN-GOMEZ <pmartin-gomez@freebox.fr>
In-Reply-To: <66e28f45523309dbfda4d9e127e250793a7b15b7.camel@sipsolutions.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_091233_094926_69D9C2DD 
X-CRM114-Status: GOOD (  12.16  )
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
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 31/12/2026 13:24, Johannes Berg wrote:
> On Thu, 2026-12-31 at 11:52 +0000, Florian Maurer wrote:
>> We therefore always stop the
>> session and start a new one, as for a different token.
> 
> I don't see how this is acceptable to the spec.
> 
> pw-bot: rejected
I agree that this statement per se is not compliant regarding the spec.
But I'm not sure we agree on the why.

The issue I have with the statement is that it's only compliant in case
of success. In case of failure, an ADDBA request must be a no-op so the
previous session must be kept in place; so if you fail to start a new
session but you already stopped the old one and end up with no session
at all, you are not compliant. So the way to do it would be create
successfully the new session, have a infallible switch operation from
the old session to the new one, and then stop the old one.
Unfortunately, you will not achieve that by simply removing some lines
of code.

Pablo MG


