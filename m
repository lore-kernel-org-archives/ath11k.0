Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 279DA606A31A
	for <ath11k@archiver.kernel.org>; Sat, 26 Dec 2026 13:32:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WwBvf82v;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A7dtdI+2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=C/LTOnqQoA8kYNj0maUNKOaZqf30VvkUKIl9N4Mq68E=; b=WwBvf82vm8o0g6
	1d9SnqyCB68xPAwdSq/k+PAqUHK1v9sC8V/2PDxUY/XCjDhLUUs47dfpjHSmYqE97oxluj6hJgaCr
	CCIvONjRn70FuHo1toyXLUF3Fl/nrQn71TFW5RyZdW4z7Kez0tLqnbm9leoZEl9Sg+psb0idks+cC
	tGpOkd5F/1PdTBr9pCXTZHKCzTn/SvxXPf3eU/f1Vpu1vKeKgTtTLkWCfSsLpzYZCViuPmiMGW8BV
	KeIQ5PMw2UVb5GZhmJoZK9I+nlXcwMzowp/t0c/avhS4sFASQ3TZ3ifXl0VfxIkhtyKD2bUBHlt97
	jkbIElYwKlyd05nUow1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhRsw-0000000HUB3-3B8p;
	Sat, 26 Dec 2026 13:32:34 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhRsu-0000000HUAk-3EH3
	for ath11k@lists.infradead.org;
	Sat, 26 Dec 2026 13:32:34 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4f136311ce7so355280f8f.1
        for <ath11k@lists.infradead.org>; Sat, 26 Dec 2026 05:32:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798291950; x=1798896750; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C/LTOnqQoA8kYNj0maUNKOaZqf30VvkUKIl9N4Mq68E=;
        b=A7dtdI+2BQMXrhtakeR4xvFQ0tV8EWCYX2AfU3tHccSAXWm1ycOytDPD4bijiIgnjM
         VPEzqVtJwWI6pjILj6LhqsXaKlxMO4yxSi5aZ4vR9+heufWtNORAfbKEFX7XtOONcxCk
         iYpwxmrBIOnw4plQvSOqRpbss8VBWSqXODPgx1fRbaZwmCLkaIuxMqQHSG3bbMvnsicm
         aMs2+BYK3rdwKKEAEhsXsUX1Db8DbQL6W1pP+5vVrAXXZv986vVowaYW6RjJWMPtrtQQ
         wjizCR22xCvrxhO9k1M4q0xvb+k66ISKiUNeQTbNUVnxMmrpTnPOVz2dHyqbdnA1pGA4
         8qgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798291950; x=1798896750;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C/LTOnqQoA8kYNj0maUNKOaZqf30VvkUKIl9N4Mq68E=;
        b=NIWcFD7M35okeZvyHOlz+mjWwj514zUZ+QSNiTlPe1JiFME56izXl7v+8qr1ZcKmYY
         dikLZmb1HsJ4GoOiOt/ZkVniluBQPw4KcMniu1c9LG/oOmOVq65Fd8jMICWYz+Fe9BeE
         4xq56+NUTqhtc0ufVjG7hlttK+pawO/ql6mlRM0UHCClOa+3D2ZMMADmPUIjbAVg0pRD
         +KcZJTysbf56PEslTRHzhqMWB34Qu8Zq3rviyZzh5HwzLhsUAizNCJ1WtSHNkfT+2P/4
         GKRECa35q/KlmzgEasFFNCyTWAuJODIenXB09SSlx4JtQMBNlBLYzWbK0VmbeamqMiA5
         rYbA==
X-Forwarded-Encrypted: i=1; AL+hErHztAHTNCSPQ/tUD9T76QyuCA8zgeAJtsB0C8HPcL8eCZiR97uEkXiAlacia6B1mXtImR/HarE=@lists.infradead.org
X-Gm-Message-State: AB4q+uElH3RvmyY5Lh70tnPnKoMVio23zBO76LA2wMA5mNvAdztkixIb
	BzdABia7PdQTdfUCB27FY0Hut2xl2UyK9ygvvtokWPsD5Z5m1fZwLelI1LO672tF
X-Gm-Gg: AZFdTZczMDgVbzOQZOXHjLoBsUFqBn5Yof1oGDBwHwMwB2Wnp3ONW77RWS3pQjIVedg
	MXJrq+Qvzi7OGl0wfr4i01t9wUTcXmPmV2IjWLlhI8ygruLNVqlmdYKcVZGVizIh8BTL2j8kwGn
	4Znh6k1B4+yZnDg7tZT9NTQbMFmwcUWOz8W05j7lsyqknJ6JgMpBYP6b6geX9j5o+uq2UpEKJ26
	PP28bRGuxKzejSlbJOUwuAh5a8xEOKrx0ZktJlvU3++7ry/D7YoTBVfSMbv8Os16IkrDJE/+juS
	epFvQeX79WVzkWhnjuuUYcjhGPlgWO4aiCeGL3J6ygRUjDL/S7IMOPZbUgERw0vlVrV19yvfcWd
	R2VXBxwGvsyKCdazMtq6qiCa++xywVKmEo1EmfoyD77X2Vg1o+C9i7un9Lz/wY/FVXtkYkt1N3i
	z6r1tqCiFQycavqI06+9Fzw2hlWSP4qZ28nGmmljyVBKehhplOyFtSyoN/NeQEWGN5NP4ZeEi2W
	CxOYCJ9i10U2HcL7qWk4D1CwlNVS8k0wXfxVBofGAilU1G7GQZSRXgUhwspRXQ2e8FnmCKg8u0F
	c5dlBPi90qw4xvJbW+Q1wFuau0vE/LQ6LpqdYwsSHfifXcs9O/N/hy8p+6zpXq8wor8FEyXY4bv
	LktXWzafRrD5tfVBuDeR2e5CEosyOoDnCbho=
X-Received: by 2002:a5d:5d0d:0:b0:4f1:4171:251 with SMTP id ffacd0b85a97d-4f141710428mr18004411f8f.6.1798291950204;
        Sat, 26 Dec 2026 05:32:30 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm40620321f8f.37.2026.12.26.05.32.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 05:32:29 -0800 (PST)
Message-ID: <2b666496-1a34-4b4b-aece-cbd76e708b5b@gmail.com>
Date: Sat, 26 Dec 2026 15:32:28 +0200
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
 <b455ac0d-9392-4192-9cdd-22c48c86e872@gmail.com>
 <708f8136-5a65-41fc-96aa-d57c60a9b76a@oss.qualcomm.com>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <708f8136-5a65-41fc-96aa-d57c60a9b76a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_053232_904108_D5235ECF 
X-CRM114-Status: UNSURE (   4.01  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Great! Thanks for the detailed testing and confirmation. You can send
> your Tested-by tag, I'll add it to the patch.

Sure, here it is:

Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro

Thanks for the patch!

