Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D3EA606A336
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 14:14:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZO+pJyWP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=PUIvsU0X;
	dkim=pass (2048-bit key) header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=H29iyqZD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=p23wKk9JYh3BoIuK+DQ5SpqDyPPIeLxF8G3Fs90AduQ=; b=ZO+pJyWPFWLu6n0LdjHv3dIpER
	NfB7k7JB1gWa9Byb1+ha+8W2hHZ4v2NdsqI6Lxabd4Ak1FMh+B3SjusEfF/byQzeI32LtU6WngI7T
	f99JB8ZiqXk4dz+7HkqBXj5AQv6lwwY2x6PdYTX77uhirjajJMSYe7fMMxp7fQyUE/qU8rhuwLxFI
	K4dGoLoxtPaxlevpBSmFziVgsMkJA+lLYhEtKzaAvOYwWp+pqoh7/70W/l3kiuydQD0rDQi6zdZ0K
	c1GNGIZ/aM1e/IAbajb6VbXGB8H5bDS37GxTgYhOUpJAil/S2Y4NiOtjNNWzOpVGKW4PGBnmYuyNQ
	Q4ijYJtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgN7D-0000000DbVu-1cqI;
	Wed, 23 Dec 2026 14:14:51 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgN7B-0000000DbVI-1P1v
	for ath11k@bombadil.infradead.org;
	Wed, 23 Dec 2026 14:14:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=p23wKk9JYh3BoIuK+DQ5SpqDyPPIeLxF8G3Fs90AduQ=; b=PUIvsU0XvmWSCZf01jGPqQF6xf
	Gwa5KL9kLzq1lSjNfs5dVyDwUIjpyTfXNNnRsm0HgIZafvuDoyc2JJjoc7+ltApnaLvqbmc2SDGdL
	FJ6tq9+8iiCquP08t7rQoTsAjMqhiSUGZPUSrdpaECVni9Fe/sJEjjqyrac50KZJi0aGI8JRSzPDN
	uUKpM520WYRAouldmF08w+zym+0z+T/OAi5Ehwh0DeAh6F/BtwjqZiGzbBplA5aV1Yjd1NecQgw/H
	7PMzlmhmYKvGLjsEqOczDnuOaCqLRj20PVm08S2NC+K/4LKZSXFdNTsf9MHVJr9TAlJBk+bbsSFZL
	2aHct0gw==;
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgN78-0000000CKOs-0grE
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 14:14:48 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-38abd922fc3so2998199eec.0
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 06:14:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=morsemicro-com.20260707.gappssmtp.com; s=20260707; t=1798035283; x=1798640083; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p23wKk9JYh3BoIuK+DQ5SpqDyPPIeLxF8G3Fs90AduQ=;
        b=H29iyqZDtEnHnWKnwzCS5SSFO+YUKEpkwMu0NO9pk2gZzdpzX+QRCnKgaaHmfheDa3
         vsM9UzQKn/81rJ5xhKWZX86h9xggwFw3gk5ZA/K6KngwscY5+9UgSsh+rL9LhYwWoSZh
         8MiPSojH06Gt5cw5uhxRR1mnBzxCzmC3nACyFy2wE2pQw7eiYW7V8b1CR/922cNYs7wz
         qiUXaGjbU7VALjiGZCp/Qjx4uZ30Fce6E9tbI+jCaaUB+7AjpXdsBGF8FPajvwhnvkWf
         zLFOs5FaNpHlQr/Ju7TyL0wiynujYRzIckVVrca3quSHHpE0Jk5ySLFlDDxSjSLAGGSF
         yg/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798035283; x=1798640083;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p23wKk9JYh3BoIuK+DQ5SpqDyPPIeLxF8G3Fs90AduQ=;
        b=A0dw2CezvH8hUgZO2LqoV1Tk9B0688BQFy6fzXNkNbIAfFHplPZAE8SCDdBMRS3m0q
         oHB8yASUifmuQkf7wt9oVDa82zgsARUwksUCPyMR6Seh8CHUBAqOl5ziU3nCjPDXbm8Z
         3fI4JEGq+NC10kjB1g/3csbVgUU1Nxtg6eP62glpr4bUHLBuLcMUSagJ7nk7t5tjUsB5
         blNO/mO0hMtulp2Q+4zaBkqqU+uugtcgkWTP+nf72NGIMTObl+PYcmH/o5Bg+N747/j7
         OXw4xLoa9BA5bl+74wZpQgOozNnaW14efw/jUrpeLf9sGzw35v2KXEn8Xk0Qo46SnD/F
         Dvqw==
X-Forwarded-Encrypted: i=1; AL+hErEeV1cSBUlK0ilj7QOMlYSpxbcffW599XHkY+Zb4qInZKHqVenyFixmtJwaF1jFf0eLfGGG3WA=@lists.infradead.org
X-Gm-Message-State: AB4q+uHYrhcWO3226LE+8m5s8bi01tyjFqVB0yz7wI8Q8arb7TAz9a+E
	eIpu6kcrM79TDZGfgdpgjUUV0hBMYZHXbY34QplsSDuRLrKEBmOlsLrGkZasP5KyU/c=
X-Gm-Gg: AZFdTZcLXl1uNUv+jFCqnJI5b9ORUzUPj3iK8NCzMNrmMbC1ZRDm1mSHWB9Tvj4iye9
	rDYMVYsSEY3f/oqnohYv+DLn1LRqUcevfhWa7pMk5kS5QeEmsQZcqcrst7Q/nNVAV6G/HQQPE1s
	veDlDFIO/+fN6i3xPc2IESQe0/bCeIUeDLjY2q4YDIgJ8/UUIrTLJa6Dq+jX7Ou5Yu4EmxuA7UH
	AWUJbg6p2R5Kk/GLbfKr5gQCILjb2b6Z7uZDaJJsXmoH5ttE+Jo4JhrJVG6LWTW/rL9az3aoHK6
	z9RcBb8Er7KyO78tgO5GiISRitUfA8comHiiLnp7YiSWIm3uDdjpZt6I5YWmk5iXFRUyX7GRpDO
	+UTzrbEalcP+9i+whGsDGbZuB4rFh8m0kmp8xX6x2U2CzNve8fE+bgdP9MjUJi118Y2PSffhloD
	mEEInjdVTXpdZdLmBhlFIg1GkUYkfTfbTszHJLbQT9TOaoh9qWxu2VFdwAt+XlFmB6ijD/qvCt8
	p8/Z6fxvJJ8HyB0FVaYLLMziQY657vcc2S7yUQ6wSGBsNNtGuzcWyAX6IaDqAGLeMNS4FJNwHm7
	zva6IIwHGe12+eFlNigtVCpG/Pwiy3cu47XDK3/5DKlZOZgz1zGBbwqWet9fARULBFtcPfOGkfg
	iNC4Z8G6ktWZfJQ==
X-Received: by 2002:a05:7300:818d:b0:387:51ce:d2df with SMTP id 5a478bee46e88-38b278fefc4mr8605480eec.26.1798035282994;
        Wed, 23 Dec 2026 06:14:42 -0800 (PST)
Received: from localhost ([60.227.218.91])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394418sm42425351eec.27.2026.12.23.06.14.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 06:14:42 -0800 (PST)
Date: Thu, 24 Dec 2026 01:14:38 +1100
From: Lachlan Hodges <lachlan.hodges@morsemicro.com>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: Jeff Johnson <jjohnson@kernel.org>, linux-wireless@vger.kernel.org, 
	ath11k@lists.infradead.org, ath12k@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Muna Sinada <quic_msinada@quicinc.com>, Sven Eckelmann <sven@narfation.org>, 
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>, Shashidhar Lakkavalli <slakkavalli@datto.com>, 
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>, Ramya Gnanasekar <quic_rgnanase@quicinc.com>, 
	Kalle Valo <kvalo@kernel.org>, Dinesh Karthikeyan <quic_dinek@quicinc.com>, 
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>, Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>, 
	Jouni Malinen <quic_jouni@quicinc.com>, Venkateswara Naralasetty <quic_vnaralas@quicinc.com>, 
	Roopni Devanathan <quic_rdevanat@quicinc.com>, Sidhanta Sahu <quic_sidhanta@quicinc.com>, 
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>, Sriram R <sriram.ramachandran@oss.qualcomm.com>, 
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>, Goran Sustek <gsustek@gmail.com>, 
	John Crispin <john@phrozen.org>
Subject: Re: [PATCH ath-next RESEND 00/12] wifi: ath11k, ath12k: HTT
 statistics fixes
Message-ID: <p3szpysmmd2cwvlwzbb5s7tocpfvhsbotofcwddweou36qvq2e@rgymlhjewe5t>
References: <cover.1798028779.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798028779.git.julius@bairaktaris.de>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_141446_574798_165F57F0 
X-CRM114-Status: UNSURE (   9.99  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.0 (/)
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Julius,

I can't speak for Jeff (or Johannes) but:

On Wed, Dec 23, 2026 at 01:26:50PM +0100, Julius Bairaktaris wrote:
> Resent without changes. The first cover letter had the Message-ID of
> another series, and patchwork split this one into single patches. Please
> ignore the first posting.

You currently have 264 pending patches on patchwork, and 150 > have been
sent in the last ~2 days. Not only that, but it's the end of the year
when people are taking time off and review time (which is already
precious) is even scarcer. I would suggest slowing down, nobody can
review at the rate you are posting and you are spamming the list
daily at this point.

lachlan

