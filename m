Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE5F9606A31D
	for <ath11k@archiver.kernel.org>; Wed,  9 Dec 2026 13:29:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UWj0YZgK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=af+M2eYf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oAWj/gp03uM7AIOxrGMoBQL9LISRLheHniZnxUThsYk=; b=UWj0YZgKFprqHJ
	InH3G2j1tKLsXu6eq1PNPR4dzNTJcvVq2QoDBDWPgdAYq2Q6Kr4c0/oGX8nqXf/eFqy+amCQF3FUN
	Y/L18tmJwCnMWf6LzVmu+8860A9O/7rbY7tGPcb0WdHqmfc3cWLC8JGP+OfAWZRJVZbt//tex48Hw
	0m5t/WoXwE/6pukhU7meohzc1KBJdb7I6X7UXObq+h5ADsGwl7Jt+Zl2n9H74DWerCE6i2KOgaQll
	1LrrzO2nadHGZdQpm5PFaXNzqpA+YTYhjvc35x2iabPaGbga2/NCVEKkUDy3wIlWDx0io5zSb0hmM
	f1VHV19cAUVaoX2A5Nmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHk7-0000000C7xf-28JN;
	Wed, 09 Dec 2026 13:29:59 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHk6-0000000C7xB-2qB5
	for ath11k@lists.infradead.org;
	Wed, 09 Dec 2026 13:29:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C7EE561C7A
	for <ath11k@lists.infradead.org>; Wed,  9 Dec 2026 13:29:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B6B61F00A11;
	Wed,  9 Dec 2026 13:29:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796822997;
	bh=oAWj/gp03uM7AIOxrGMoBQL9LISRLheHniZnxUThsYk=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=af+M2eYfue5bWrJagBASMBbB5A6eh8qp7GaeCUQJWoRGw6ZDXLi0eEDQlwTUGJ6z/
	 9HJ7iJJOxVeo3jbOS3/y737HhZwbx1nTkQoYUG+wiWKpG3fIyCaNNCUc1DLIT9S3pm
	 MyUMwJ4yAmzE7bADHtotuGhhJvPOaqr6xZLP+j9Xe90hgq1aQkTTGXXRMWvqcmUTjr
	 7JiVTh8DX8WOWqMJOZJoKdf38JbP8pW13JCHCJ1NfJK5Qy06mheA4R3QQ0QT56/UPm
	 NXQjfxXBedcxwTmRFUXeMYBMu8z7115BFAGB7Ul+ySmXaC6Qk1NbV2d28EhMaR1VN3
	 iS1EUR5HBuK3Q==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfauth.ams.internal (Postfix) with ESMTP id 60114198003A;
	Wed,  9 Dec 2026 08:29:55 -0500 (EST)
Received: from ams-imap-19 ([10.64.2.39])
  by ams-compute-01.internal (MEProxy); Wed, 09 Dec 2026 08:29:55 -0500
X-ME-Sender: <xms:0VcZa3oDRyYYL_00J0N8H4ujWukqrcOq7IwqDyhgfkDJqGLi-Nl2KA>
    <xme:0VcZa8fqYvWdkS1uhVhgMVnaEqCasmpu4-5vLNBMEJYVbks-_6s5jzy0p-rETDyi9
    bO4L2iXBx-ezeyG5NpzEF11rjIGbQTxvsYcbcujuNGyvNHSFN-i6fMp>
X-ME-Proxy-Cause: dmFkZTEvdUzeQ5JO6qCpikIrxybzZdvQ2G7ER9aQxNBlL/3b2+0JLwTNeIlmkpw3t4cTDP
    9uGkSxz6ZHSUFMPTqduKnU634j5o+knlSWCHcuQP/SWII5Yrmqz1DKBIaIe7j/0FkbSVeO
    FZKalb2QO0an/YXUBti4WoP9eyMeWCjI8QbvWnu6NSAuMD8WBp/YIJ6C9J9bRb79O9k6mL
    v/OplAy/YJjlFJC1wXQ/6+DdCgKlCXT5kG8dZ+MXrbeQhtRqa/3EjHRbocLD0aDpQzWqyk
    SS+ClveT1kkhUhNQa5XJTFLeGhtATXY7lGRjByOBXKlQdSG+wBaYF1b1bVGNTo0JhLStde
    KGVqrsvCHQXKE77WAgSWwbzXuJYf8vxFEA9G2wfQZCfciSr7wYzxPo0WGFwIKr7KYd+3aZ
    LkLcMKavMuuz+Qi0P0Ey7rSh/OWQ7PK2fXvu9KKf1mnVtqfWlHMs7nzojz4wczUoc5X+w+
    YzeXcN3Jp3WG723y1avFY+ghK8Pvg0/M7y8OeXI7Pn+Zw8gq1Fry9WJGJEK+QaKNnXn1h1
    kEU0EFgNqM8ho2unr/vZSu/v4y4elCKAbWx7Z/8egZguYtc6aYNOTfbYNA4ZQ4Ryrugmkf
    IBTV09j0M+kUMDMHq79UdzSnCnK7S5goOn+DiHWYZkPUCYhqPWEpf35Raq+w
X-ME-Proxy: <xmx:01cZawQEmiGC5umFNC5GmQM-dP3VJK_GUvA5fcyaRMjjpzD2XOYgZg>
    <xmx:01cZa5ObdSilz2FJ7w7gA9j06sD5Bbzh9TfCMSEhZZNKXyrylVIz-w>
    <xmx:01cZaxVjSFFzGzMsu6W4fyroECECWaqcgwXKVIpnKuGoLLhdZEAxxw>
    <xmx:01cZa4f0X01HeV8nXBm_Mf5vPFWi4D5RC-brD90iu6HuRvz6ARHpBw>
    <xmx:01cZa1v6EkmaFVX8TMTUymVwam787xOKyeZjZTJoDEodNZJ_1P467mzC>
Feedback-ID: ia3204a8f:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id D55BA2F8005A; Wed,  9 Dec 2026 08:29:53 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: Ahpv6WovA7Zs
Date: Wed, 09 Dec 2026 14:29:33 +0100
From: "Imre Kaloz" <kaloz@kernel.org>
To: "Alexander Wilhelm" <alexander.wilhelm@westermo.com>
Cc: "Jeff Johnson" <jjohnson@kernel.org>, linux-wireless@vger.kernel.org,
 ath11k@lists.infradead.org
Message-Id: <b5bfec1b-4526-4b10-aeaf-90d5887e36d6@app.fastmail.com>
In-Reply-To: <axlOevcLxBPfk1Nw@fue-alewi-linux>
References: <20261119-ath11k-support-big-endian-hosts-v1-0-c82fe63f9859@westermo.com>
 <20261209114627.8357-1-kaloz@kernel.org> <axlOevcLxBPfk1Nw@fue-alewi-linux>
Subject: Re: [PATCH RFC 0/7] wifi: ath11k: support big endian hosts
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alexander,

On Wed, Dec 9, 2026, at 13:50, Alexander Wilhelm wrote:
> On Wed, Dec 09, 2026 at 12:46:25PM +0100, Imre Kaloz wrote:
>> Hi Alexander,
>> 
>> Tested on a big-endian MIPS64 Octeon (CN7020) with a QCA6391 on PCIe.
>> Without the series the firmware rejects the wlan config (QMI error
>> 48); with it the card scans, associates on 5 GHz and passes traffic.
>> 
>> Tested-by: Imre Kaloz <kaloz@kernel.org> # QCA6391, Octeon CN7020 (BE)
<snip>

> Nice to hear that! Did you use the latest ath master branch or the base commit
> mentioned in the patch series? I'm using a QCN9074 over PCIe on my QorIQ T1023
> platform, still running a v6.18.55 backport on OpenWrt. I hope more testers will
> be interested in supporting the upstream driver on big endian hosts.

Neither, actually. I applied the series on top of Thomas' mips-next plus a few
pending Octeon PCIe and MSI fixes, which this board needs for a working link
and MSI in the first place.


Thanks,

Imre

