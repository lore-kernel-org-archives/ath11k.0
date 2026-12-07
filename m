Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6AC4606A31D
	for <ath11k@archiver.kernel.org>; Mon,  7 Dec 2026 10:03:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m2Z4WCSB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rT9DBe3p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:MIME-Version:From:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Iokc2MyTOjJHhQaLrJIsmjMa984YWXfAz94ExxTv4jw=; b=m2Z4WCSBvp+rFh0bKpoczuVng2
	qRBA4gri0dKafSX0HwsA+EXWn5n9EzRaNyPRveo7M0WV1mV6dgLA+6K3/4KzrbvQj4bx1XtSie6Ib
	oJ5Wyr9blmUwCprBcqIb33p7KGRMOH3ETkseeOWEgFbLBfGSs7DvV1n6VbMGLagksVEF5fStwp5ng
	N/2GzqWr6U4F6ljn428ZvmIvL9wXDY7js4Kd/6ZOw51MTqttpeVmF6SKbnapxuh6F50tEupDYiOsX
	lYgci9cNahQbtLkFNeIFD+LF9wxBePAUef5u21Ou9vnKPObj6gGGZxpPGxzFPqumzXgAsVpM/A34w
	H0R4M1qw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVZU-00000005BjL-083F;
	Mon, 07 Dec 2026 10:03:48 +0000
Received: from mail-yw1-x1135.google.com ([2607:f8b0:4864:20::1135])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVZR-00000005Bi9-2WfF
	for ath11k@lists.infradead.org;
	Mon, 07 Dec 2026 10:03:46 +0000
Received: by mail-yw1-x1135.google.com with SMTP id 00721157ae682-8b4dd5cb4f6so20676107b3.2
        for <ath11k@lists.infradead.org>; Mon, 07 Dec 2026 02:03:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796637824; cv=none;
        d=google.com; s=arc-20260327;
        b=FgK/WmRYuXbEgDxBlM23ISyruMQti08wjo6tZ0uDTXAFn2mLyZPtDqFxlMVClyXIGd
         yC/afqVTEbZVb1wKQ1grlgeKP1wIgJjcyRL2Kzn6QKbUT0pnmCeibs4tzRLVxSxPxUtm
         lkpJGm1PBIsMuz5/9LDGx9xEVldK3mh0wY6v2lHGCFvAC1zIYIKayNVovM3pIpvsiZIB
         m/N9ebkEC8xOI/FLekjAxuxUHuA5hNtkpoFphXZsC5Z6yFkOdAQKFJGYF0xYLEopydUj
         ZRWrmjtGm+bxlzgOA43qQzTBSabyBtHkb7qV5hyJmGQlPQfM2vcDTqxJE5ay5zX5ian3
         VBNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=Iokc2MyTOjJHhQaLrJIsmjMa984YWXfAz94ExxTv4jw=;
        fh=yrmNK2MtBc46W/Pum0yDWO1WU+90n0+9Fgh7cWQv70c=;
        b=rJtniEkqRzm8zAVETS5thjlxlZ722EbykZt+ve3wqv4Lg3KqhKjfaDTFkMq3dO4SQ2
         IvlgI9vDuM0cEZfDnf4zQb0InzCOX54EEvs7C7fprb39wjnXZ20CWCTJZk+VvedTFGmO
         tVssECEEbmpcKnmvkIMuPGdEfuU9LzI/Ww6MmRTi87zzbtpM95d2rpmbMw0GoyXs4WyJ
         3dmnGqh/8eC4k3JJh/YU29A2BBXyxcB5HuBeL+faV7JixyWNtMDwa0OHbnmlvVtrgjFX
         2XFku/sv9V3xKm0HDZrNUDEEQYNQZcpZgmYhBv5naeMaTisc2lwSq0grHoDsn6ItqcXJ
         v7lA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796637824; x=1797242624; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Iokc2MyTOjJHhQaLrJIsmjMa984YWXfAz94ExxTv4jw=;
        b=rT9DBe3pBvCz1Qgp23nw5Gvr0Co84KhTNGt20WaDpOzOk65ysB/AFqgcqPeo8INC3R
         7+9Cp2QuMfZ/dwxnSQFE+qQkstSqDvS2joFslIDsmp278F6Co7L2EIDga6jiyCg5bdtl
         BtzjxlUzAlmyGuMQvvCWUgQCp0xxYFI40g14vIMBGr00BVCIpnutZjaYhUAdGEsnMEa4
         s1aonLVThwY0MFGg2L0TCubwT4RsKWUEkIzvcIbFOpitVXTAB8OVJF7IeuuPiDX4pU8o
         yvA6Rx+uY8AxjaUjffZNPaV1a9JTVNVyn/o2bdipqfDeZ/C5qn199SMB0sEqjVFnpVkN
         xiMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796637824; x=1797242624;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Iokc2MyTOjJHhQaLrJIsmjMa984YWXfAz94ExxTv4jw=;
        b=yO+J+eEZMpG4biy/EX05chV12tcLq+nWWENA4ssgj6lrLlWdy27VU5eLX5OXakgabu
         8IJGa8LpBjP9bXn/zP060erSdtkgrIktenjDCKCXIwQFfBo0O6jPyDxglKPEUtS4f2Yp
         hLn48q21R2Fo+6XAME4cnfd/btVltuDdcpswweQrqpZ6gdNAd6pgbJndDRX6yrNqO+P0
         WK77m9HnL9t90iTUlWqpzcxuSmfGtBhyf2fyQ5HtdeGrqD/xNHAHtC6JhVuLjgy61GoJ
         3I5k4ZnjUZlNxKYypwxnDT1Qc5R1n9fE9NL/FEXvarStepk6IbqjWyrlDnilalPAClQy
         LkpA==
X-Gm-Message-State: AB4q+uHfZLCcb2oymui/TpHFbORHImjVgxxFCvHtbVShXlfYPLkAm2jO
	MQ3VWqqGSD8XpOAeAsEH/IQZiTJgRcINFKOhar21AqlMWLa7d7tTHtExfHqDDbybrI0eI9fuHF6
	XX1cRIGmxk7UIl4VMMcstZ9pM9eDyxeMV+w==
X-Gm-Gg: AZFdTZfSjBzOguR8sjWO7eHWCXDWL5TlkrpH+GLMkgRsLSPjG/CGXT5bY4V0nBGi+s7
	856sM97R5mpIIU3Qcv6C6WoBhWaAt5bFuGky3h9YcLt6mUq867bova4hlUmwGeapFcwvjfTvijX
	ZGIfVaNysjwx3v/l4yy5sSB3UH5sK1y9PlfunPiBaViSfDylGehlBim4VVpC9jzEDETazVCvbsE
	dvZbyfB9YgSKjhFWRLIwuoag0wPml1Ecew7yU8Z5O+YzUA+lH8n9vdX6buGqlBZb7UR6Yhocvjq
	2he+hhAlI8jDA8WFohbP9MsUeipVhqISJElrrBTioCWRUd8ZNR5IeKNL4IcfM3WNor6DbmLu2nd
	ipVfbOCmiz3nA51ziRIsEzn22zO+747hlGQ==
X-Received: by 2002:a05:690e:4848:b0:67d:ae91:a650 with SMTP id
 956f58d0204a3-67f7242d352mr3393356d50.35.1796637824119; Mon, 07 Dec 2026
 02:03:44 -0800 (PST)
Received: from 16659893159 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 7 Dec 2026 02:03:43 -0800
From: Steve Meek <stevemeek82@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 7 Dec 2026 02:03:43 -0800
X-Gm-Features: Aa3M54qTB-lF9jEZsShivujLfWb6zvqGKThcwb_6K2k6bFOPrr47pc84tQ9Vjsw
Message-ID: <CAPzME4bFjaZeyHS1hdF5meDOQp8=mEwF=2HGxiFo6D-MpZTx1w@mail.gmail.com>
Subject: ath11k: firmware regdb missing UK 5725-5850 MHz for GB
To: ath11k@lists.infradead.org, linux-wireless@vger.kernel.org
Cc: Jeff Johnson <jjohnson@kernel.org>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_020345_650401_3627C753 
X-CRM114-Status: UNSURE (   5.26  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.7 (/)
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
X-Spam-Status: No, score=-2.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,LOCALPART_IN_SUBJECT,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

With country GB, ath11k does not offer 5 GHz channels 144-165. The
firmware's built-in regulatory database maps GB to the EU ETSI domain,
which ends at 5710 MHz. Ofcom has allowed indoor RLANs in 5725-5850 MHz
at 200 mW EIRP since 2017 (IR 2030), and wireless-regdb has carried that
rule for GB since 2021. As ath11k is self-managed, wireless-regdb
doesn't help and hostapd refuses channel 149 ("Frequency 5745 (primary)
not allowed for AP mode").

I see this on an IPQ5018 router (Xunison D50) with both radios:

- IPQ5018 / QCN6122: WLAN.HK.2.7.0.1-01744 (2022-08-04)
- QCN9074: fw_version 0x290b8862 (2024-09-23)

The only way round it at the moment is to set the country to US, which
isn't right for a UK device.

For testing I applied a small driver-side change, based on one already
used in an OpenWrt fork. It adds a GB 5725-5850 MHz, 80 MHz, NO-OUTDOOR
rule on top of the rules the firmware sends, only for GB and only where
the firmware doesn't already cover the band. The 5 GHz radio is now
running on channel 149 @ 80MHz under GB.

Is Qualcomm planning to update the firmware regdb for GB? If not, would
a driver-side table like this be acceptable upstream? I'm happy to send
it as a proper patch if so.

Thanks,
Steve Meek

