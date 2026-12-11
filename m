Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981508;
	b=DVvvz7zxfaTaY7F8MDuuwKRi1pG+d4WtUzdOQfpvS7BO6uX06cMYR0dWpFClVSCbpwIH
	 j7IKEvBwN6eMZe1lG7cTr4gerHMAYCbCCF4VHx6qwdCcOPJ/z/1uIi8AvkK4iG+MDOqui
	 BmARp9rANN1wLl8E3FXikDXkEQbPMo/fV/xHY/qe7sOpgndRWO0WKKWFlabuu6Ob0p/2/
	 HZD6vffbIQisy77fWP4jQ6uuq/JdR70pmF+swo8sfTYuurlEykDUpQDTX8I/f80pftEcM
	 +tjjfALDM9eIJLGQrh24HsJxCARB0waUccBIcM6m2GVNr8jhoLPFuEZ+/uV55GjQwuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981508;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:
	 Subject:To:CC:References:From:Message-ID:Date:User-Agent:MIME-Version:
	 In-Reply-To:Content-Type:Content-Language:Content-Transfer-Encoding:
	 X-Originating-IP:X-ClientProxiedBy;
	bh=BWPKJcfvXcWXIMOsl7hdw94aMjn7wPhGlVD+W8cuHx4=;
	b=H6M9nXNLXPmIj9pQbfXxA4FMlut8murC0NQoj8Vg5v/vUIAdP5D0+hj4/4URoX9StBi5
	 Lc93JoQE+0YqNDEAX7VMMu1lRMGaKH5Q3VjJ+kBF94EmKDHfWCSVjh7qGdg2AY3u2/pET
	 5Z+nQn92bhMLKw9y4VB5dsFhSXio0yCHjjGCqBQ7w4Wy7THGadr0bLRhK302EVwBITzOS
	 3kaj+jSaLzeMke/b/zJwitkACloBXsDvbppDDG/pKwlNVtFVbsKtefHXVrSmBijTuBT+J
	 qUU+Owgx3Uu1thzZu728TvS5ARNdkufSwXmLtL/KQ0bbgZxQab4woZ7aHLvW8MBLW7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=kCdp4aZb;
	arc=none smtp.remote-ip=113.46.200.220
Received: from canpmsgout05.his.huawei.com (canpmsgout05.his.huawei.com [113.46.200.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AF0E606A329
	for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 09:31:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AF0E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=kCdp4aZb
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=BWPKJcfvXcWXIMOsl7hdw94aMjn7wPhGlVD+W8cuHx4=;
	b=kCdp4aZbPnUQCT5VY0EcyYrwAEn2sqw6kKLe1lbEoj4R/SVlkerwTaX7BGvD+VjpeLUA0MqjU
	ecGnsypAsrjYigG6nkD73aAnzQaSFsIr0KN3Ron15yzYHIDscIFC62OybukObMfyoXVFpws49vF
	ixUJyQMzWJgd7n9acNaWf0c=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jm46Y1pznz12LFf;
	Fri, 11 Dec 2026 17:29:57 +0800 (CST)
Received: from dggpemr500003.china.huawei.com (unknown [7.185.36.129])
	by mail.maildlp.com (Postfix) with ESMTPS id AB3714056E;
	Fri, 11 Dec 2026 17:31:37 +0800 (CST)
Received: from whupemq500014.china.huawei.com (7.152.184.187) by
 dggpemr500003.china.huawei.com (7.185.36.129) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 17:31:37 +0800
Received: from [10.174.178.219] (10.174.178.219) by
 whupemq500014.china.huawei.com (7.152.184.187) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 17:31:35 +0800
Subject: Re: [PATCH v2] KVM: arm64: gic-v5: Limit IRS_IDR2.ID_BITS to 16 bits
To: Fuad Tabba <fuad.tabba@linux.dev>
CC: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
	<kvmarm@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, Sascha Bischoff <sascha.bischoff@arm.com>,
	Joey Gouly <joey.gouly@arm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>, Catalin Marinas
	<catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Fuad Tabba
	<tabba@google.com>
References: <20261202100559.1607674-1-fuad.tabba@linux.dev>
From: Zenghui Yu <yuzenghui@huawei.com>
Message-ID: <7bde0fb2-5072-748e-20df-bfbf2f9ff17b@huawei.com>
Date: Fri, 11 Dec 2026 17:31:34 +0800
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:68.0) Gecko/20100101
 Thunderbird/68.12.1
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261202100559.1607674-1-fuad.tabba@linux.dev>
Content-Type: text/plain; charset="utf-8"
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 whupemq500014.china.huawei.com (7.152.184.187)

On 2026/12/2 18:05, Fuad Tabba wrote:
> KVM limits a GICv5 guest to 16 ID bits, but a userspace write to
> IRS_IDR2 accepts an ID_BITS as large as the host IRS's. Without
> two-level IST support in the host IRS, KVM backs the guest's LPI IST
> with a single kzalloc(), which warns and fails once the IST is larger
> than KMALLOC_MAX_SIZE.
> 
> Reject more than 16 ID bits. Userspace writes to IRS_IDR2 are new in
> this cycle, so no release has them.
> 
> Fixes: 71091136d1452 ("KVM: arm64: gic-v5: Handle userspace accesses to IRS MMIO region")
> Suggested-by: Sascha Bischoff <sascha.bischoff@arm.com>
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>

Reviewed-by: Zenghui Yu <yuzenghui@huawei.com>

Thanks,
Zenghui
