Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798471532;
	b=4WJwXwQPdUW4V+gLKwn4KBx8Tzo3R06WfO7oV9lKu3f2bUl13CnfDIADzpV+EJ9JCAeX
	 moDONsmutF46U9vhEwSJcI6JdpUxte148Yime29XyqaFQDbbzFehmopoTn+Jf3tv5ypkD
	 M4h1o7E1w9rzSxP0Vnw6VrfJCw3rziDvPdzzhm5UnRexE3QIxZG6+jhiLmTXKu8z89loE
	 yRFRbwjeS30h38IiwLpVT1NHmNVty+h+MvFNZo3/OIwNjweQhRk5o1KP2tU2PZ2yz9KR6
	 wCdn3H7FbW+WyIVb1WzJ+N6jYBtAMsN9Zorl2ibnks13xMhA9txsI4hK5uVEJWE1v9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798471532;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=cx3DAKyUTxST5iOeIXsUk7es7yDzx8Yo4bNJwDZIqe8=;
	b=FQ11mV1I60IIxiACpSpPltuEZYPeFskxeCalQere1Efg7Afa8Ek65oPrSPN3zJeJLkHE
	 oyU9ECo6iArmxlEF5RL+W18dtcZdNy4lTpmzEPa3XaW13jj3H9ZDOqb/CcgtxBT8m/5bV
	 so1edVN1T279EQbDYOpRGPn1Ws9uY+B2Uhs4AADEm7g3MvUC3sujF+UOgMMRI3lsa/Sav
	 MKdm9k6uXFuYh7S5Hu8GOW0WZODsXQ7hrFhN4milcTjEMSX1O+hxS5KbbufGQRdb3A8d5
	 2g+i8WMnJZ3vUUgFZopHmOfnkGlXL0Ee1KfDc5ftereYV/tarqC+VGy3IOgumFwXSPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A9ZvadDY;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EBB5606A682;
	Mon, 28 Dec 2026 15:25:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EBB5606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A9ZvadDY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798471532; x=1830007532;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=cx3DAKyUTxST5iOeIXsUk7es7yDzx8Yo4bNJwDZIqe8=;
  b=A9ZvadDY3Td8ALbl1rVRXqhV6eg/ab9ymEapjipNqkar82KvC1aKOISk
   1EEfSYkHWby3VUP/a84g8gRUzNLA+UyF93mBI+6PM8tD6d+kQmq/7nvgY
   2fgjxTPevR25HeKOyHsUwXGeRPkVfrgV6u3UaW5OYzC2gGue9tNACFxYK
   5bNNITp9dSBmCfwd3fJ0hFWmXiGOHL9A3N5upDe2MiYqfbvKaLlIoWWLl
   +q7Lph8Ii2OR41XS4PnrJ0s1SzhkbzcVQ3OvUQX5zM7ZLjiMzC3X6dPu+
   f9RlbekN19FzkrK638z7arZNBm7Wl9HWDThxX8v45G0dYxJbIh/J1AqxZ
   w==;
X-CSE-ConnectionGUID: rzQTvwN1RuqZGKV/WNrwRg==
X-CSE-MsgGUID: X2kBukbfSPWKMJ0Q1TOjHw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7546611"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7546611"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 07:25:31 -0800
X-CSE-ConnectionGUID: uRpkOcHqT1yovAbVOquLfg==
X-CSE-MsgGUID: AYHUdhCQR02HoJBoUcoVuA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="22206351"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 28 Dec 2026 07:25:25 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiCbC-000000003l5-2yFD;
	Mon, 28 Dec 2026 15:25:22 +0000
Date: Mon, 28 Dec 2026 16:25:04 +0100
From: kernel test robot <lkp@intel.com>
To: Hongyu Xie <xiehongyu1@kylinos.cn>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>, Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: oe-kbuild-all@lists.linux.dev,
	Linux Memory Management List <linux-mm@kvack.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>, Juergen Gross <jgross@suse.com>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G . Piccoli" <gpiccoli@igalia.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev,
	virtualization@lists.linux.dev, linux-perf-users@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH 6/7] watchdog: add cross-CPU idle diagnostics and
 nohz_full heartbeat monitor
Message-ID: <20261228162355.WOG1AQKF-lkp@intel.com>
References: <20261228055646.13626-7-xiehongyu1@kylinos.cn>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228055646.13626-7-xiehongyu1@kylinos.cn>

Hi Hongyu,

kernel test robot noticed the following build warnings:

[auto build test WARNING on linus/master]
[also build test WARNING on next-20261221]
[cannot apply to groeck-staging/hwmon groeck-staging/hwmon-next groeck-staging/watchdog groeck-staging/watchdog-next arm64/for-next/core v7.4]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Hongyu-Xie/watchdog-add-touch-budget-limit-to-detect-touch_nmi_watchdog-livelocks/20261228-135640
base:   linus/master
patch link:    https://lore.kernel.org/r/20261228055646.13626-7-xiehongyu1%40kylinos.cn
patch subject: [PATCH 6/7] watchdog: add cross-CPU idle diagnostics and nohz_full heartbeat monitor
config: i386-randconfig-2002-20261228 (https://download.01.org/0day-ci/archive/20261228/20261228162355.WOG1AQKF-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261228/20261228162355.WOG1AQKF-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261228162355.WOG1AQKF-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> kernel/watchdog.c:509:22: warning: 'watchdog_nohz_heartbeat_read_beats' defined but not used [-Wunused-function]
     509 | VISIBLE_IF_KUNIT u64 watchdog_nohz_heartbeat_read_beats(unsigned int cpu)
         |                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>> kernel/watchdog.c:501:23: warning: 'watchdog_nohz_heartbeat_is_registered' defined but not used [-Wunused-function]
     501 | VISIBLE_IF_KUNIT bool watchdog_nohz_heartbeat_is_registered(unsigned int cpu)
         |                       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~


vim +/watchdog_nohz_heartbeat_read_beats +509 kernel/watchdog.c

   500	
 > 501	VISIBLE_IF_KUNIT bool watchdog_nohz_heartbeat_is_registered(unsigned int cpu)
   502	{
   503		if (cpu >= nr_cpu_ids)
   504			return false;
   505		return READ_ONCE(per_cpu_ptr(&watchdog_nohz_hb_mons, cpu)->registered);
   506	}
   507	EXPORT_SYMBOL_IF_KUNIT(watchdog_nohz_heartbeat_is_registered);
   508	
 > 509	VISIBLE_IF_KUNIT u64 watchdog_nohz_heartbeat_read_beats(unsigned int cpu)
   510	{
   511		if (cpu >= nr_cpu_ids)
   512			return 0;
   513		return atomic64_read(&per_cpu_ptr(&watchdog_nohz_hb_cnts, cpu)->beats);
   514	}
   515	EXPORT_SYMBOL_IF_KUNIT(watchdog_nohz_heartbeat_read_beats);
   516	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
