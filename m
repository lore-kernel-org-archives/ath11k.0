Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E257606A31A
	for <ath11k@archiver.kernel.org>; Sat, 26 Dec 2026 20:51:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3EC3jdEg;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=VfXi11XV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Content-Type:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BPZaIJ7VNQaF+axmilPQnZ3YKsO0sdb5uaMzHqb7hSw=; b=3EC3jdEgu6f9sh
	phx6WvALsP7aio1FZMPuaDuoP94xL9GUhR8bRj2jmHLZShfEwVf4b9gmW8Utl3A6/xB7Qa5PSZ7Wb
	6rRia9w1l1KH6APYAuJc9DcjuGUo5J7Gp86U2R+6yoIM5VpXBH/1IK4rjqJAlNKhuD9pjuzQu0jwt
	vyLJgmXfXOuHoLkNLyDYDCIzXDlEhFQkF2Reipsf4liC1I0WHmO/pOfE2wn/lVY1YwQUdAOy/XNtQ
	cMHWLjvwvb7PIOmgwdk1UVVWdc6ADYyMpvAWv7kR5SC0vIlzDf5cDVXvyVeWPeQ5XKW3Ff1fOcEqC
	lAot6//BP0pyKDMZQnHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYk4-00000000D0H-2bO0;
	Sat, 26 Dec 2026 20:51:52 +0000
Received: from mail-ed1-x534.google.com ([2a00:1450:4864:20::534])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYk1-00000000CzU-1dDL
	for ath11k@lists.infradead.org;
	Sat, 26 Dec 2026 20:51:50 +0000
Received: by mail-ed1-x534.google.com with SMTP id 4fb4d7f45d1cf-6d0388e5a53so6676082a12.3
        for <ath11k@lists.infradead.org>; Sat, 26 Dec 2026 12:51:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798318307; x=1798923107; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BPZaIJ7VNQaF+axmilPQnZ3YKsO0sdb5uaMzHqb7hSw=;
        b=VfXi11XVEmm8JIwWqSYy4EhYN0rt+68ts4rwBmax2wYnRGU3xD4sNlHf+NbKTHZLK8
         j+VHqjZPQmsKC83PQtfKfyhQlf9RqcJVzdVpVzXzb/tSl0++fHVZi/lHfSDJdtSmhhwo
         IAa7A9w9OFEW1mOkG1+rV8466wlosUyohC4fZNDTmoONdblSuvAb8/LFa4z0S3Tm15fJ
         AW0YXlkQ322y+Pf4u5IUwMUgj7FxZ13PCtoc/TfFerGoj24X1/S6QK4SvOJyqS5ueXso
         CTaS1JdyD05pc16SrBS0s71crmF0t8l1Q1oyiT92X77JA6mqKhwd9f2zfB1ONg4f9omB
         18fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798318307; x=1798923107;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BPZaIJ7VNQaF+axmilPQnZ3YKsO0sdb5uaMzHqb7hSw=;
        b=LxaVXQMUlSi6KzCpq/8fF7sB+sbgF1NtODDmDqFLMVaMnCXju14++qN9/kPNDtLaUc
         LluY8u7lo30UvGhusIdb/obL3tpIxF8byWQIYfFkFNWhpEk+WMx+DSgXfeILQdUHFlzf
         3DLyFXDEjCNjcaX78cD83eqNzJ8puBrd6jgyKjw413vTXipWrJGJCHdAVsq8R125nNaT
         +qoI4zNRRa+wW6lpvY7ioFHtiA3X0evuuzM2DhcUqejIKb+ib2/VOuLkGbpEF0tA2O5+
         eXipVyFowraZsRDiCItJ+T0wwQnpRfy5bL/4Y3grmlxALWCvqo8nUGgdXtuSvTZlbgey
         WsjQ==
X-Gm-Message-State: AB4q+uGkre6k144LKK+bVeIsWJhP3sBEZbx7EgPmZrJBHAXLNYBXRb5A
	xN16cOsKYVVFVfm7OQwxXaYvQe6UWfxQecd23lJ1gKOybVGl+4LsF+2DmS72wxVj/A==
X-Gm-Gg: AZFdTZdEfgv8QKPOTRu3uGXNvt5ZltBGAenVl9C1m7LkCWeitVSo5UBHNbkVzd+RG3q
	Yo7MnUK4DzUesZ8BEOSHGdrHs9lSMWXi/dpIq4h2OQxqfeIrABrWe6xeImc68ZzOvR8t8TTtHlP
	URuyUjqAnx9E24tuoDQwe0h/w8OSJRpm0+CIfqWyZAkfEKkN2E0s5tF46wlnAeXtwwkVBC5/Syg
	2lSCCpQaPAlvenrN329EK4CLuar5Rziq6lDIhiG9lWmii890du/3dKJECnerLsdXrT5Y1rPC2eJ
	cbO1Wa/FzcrOULOgLsvnwNSukxPn7HJwIWyFzwyi3puI927xVY1Nvz3qTCKbooHORcLi738oc9s
	7gzkfYtKFey4DrJ/p/aGo0y77XFr8ypCgk5cA9xHXm+kf2OklQEdhpVAT77CusIa4685YsQZSFj
	DQop8COKq2LZ45ZG7mL/tiFt7yRfyUqZlR/gbhAasVsrBhV61wUjrJmbyRXXGFFWhwZLpeLbkOV
	0WYurAOlU7YcEdOnWp+rR2G/kxY7HbUss65WTUaGlv3V5Pyf/SJ0OKXX7WbfrJrynMj9D+3V0/W
	OhOaN74npmYEVKhhLBBzLnB1kkM23MZg6BrSAYAWxgRDUPLDjT0JUR5wGtUSBmU3yCBgChVD3qC
	+M8+WvebhhndQPRo3zko77NRpiX0lpAVfpMeqF4muQ5/v9azPe2zEWpa3e4iPB//FhrbhpxEppY
	DTd09xKQ2olHYMUmDUkjdHLVDpjsajvAE/LIhXcc/ZVFU8Bb2jHiYYim3UpaqDzMUcqxW6825hW
	XXnikiLEo5a9ZXh2sGxpD0Xskr8J6jJVeRcO7H64eJ9u7ilIDvQYrDH1akawY4SwoDSpwzYLcU1
	K5tckSEYy5hIUuNzh/3v+WLiHH1kaCVZeqz/ZOlJ0i3fgjAiT8ADKqUnxoKmOdZ0h5MmZp+6byA
	=
X-Received: by 2002:a05:6402:241a:b0:6c7:2194:ce60 with SMTP id 4fb4d7f45d1cf-6d30055a900mr7888932a12.45.1798318307538;
        Sat, 26 Dec 2026 12:51:47 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d1c41a565bsm4936076a12.21.2026.12.26.12.51.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:51:46 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org, ath12k@lists.infradead.org, linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next v2 0/2] wifi: ath11k, ath12k: request firmware-2.bin directly
In-Reply-To: <20261114222058.184034-1-julius@bairaktaris.de>
References: <20261114222058.184034-1-julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:51:45 +0100
Message-ID: <20261224-13-1211600-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_125149_465276_5E1CF816 
X-CRM114-Status: UNSURE (   4.64  )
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

On Sat, 14 Nov 2026 23:20:56 +0100, Julius Bairaktaris wrote:
> ath11k and ath12k request the optional firmware-2.bin with [...]

I withdraw this series. Too many of my patches are pending, and I do not
plan to send this one again.

Julius

