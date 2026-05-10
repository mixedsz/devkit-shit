Config = {}
Config.Debug = false

Config.ESXgetSharedObject  = 'es_extended'
Config.QBCoreGetCoreObject = 'qb-core'

Config.Distance = 2.0

Config.System = 'textui'  -- 'ox_target' | 'qb-target' | 'textui'


Config.Cooldown = {
    enable = true,
    time = 600 -- in seconds
}

Config.DoctorSlipItem = {
    enable = true,
    item   = 'docslip'
}


Config.EMSJobs = {
    'ambulance',
    'ems',
}

Config.EMSCount = 0 -- or more to be able to use


Config.TherapyLocations = {
    Pillbox = {
        coords = vec4(78.4664, -402.5275, 39.3540, 157.0951),
        cost = 25000,
        ped = {
            model = 's_m_m_doctor_01',
            coords = vec4(78.4664, -402.5275, 39.3540, 157.0951),
        },
        steps = {
            step1 = {
                coords = vec4(76.3541, -403.3830, 39.3332, 177.5338),
                progress = {
                    duration  = 6000,
                    label     = "Stretching...",
                    canCancel = false,
                    disable   = {
                        move   = true,
                        combat = true,
                    },
                    anim = {
                        dict = "mini@triathlon",
                        clip = "idle_e",
                        flag = 7
                    },
                }
            },
            step2 = {
                coords = vec4(79.8735, -404.6290, 39.3615, 6.7968),
                progress = {
                    duration  = 6000,
                    label     = "Stretching...",
                    canCancel = false,
                    disable   = {
                        move   = true,
                        combat = true,
                    },
                    anim = {
                        dict = "mini@triathlon",
                        clip = "idle_f",
                        flag = 7
                    },
                }
            },
            step3 = {
                coords = vec4(77.5472, -405.6616, 39.3387, 158.1249),
                progress = {
                    duration  = 6000,
                    label     = "Exercising...",
                    canCancel = false,
                    disable   = {
                        move   = true,
                        combat = true,
                    },
                    anim = {
                        dict = "timetable@reunited@ig_2",
                        clip = "jimmy_getknocked",
                        flag = 7
                    },
                }
            },
            }
    },
CayoPerico = {
        coords = vec4(5198.0337, -5012.7637, 14.3701, 45.5706),
        cost = 25000,
        ped = {
            model = 's_m_m_doctor_01',
            coords = vec4(5198.0337, -5012.7637, 14.3701, 45.5706),
        },
        steps = {
            step1 = {
                coords = vec4(5195.3921, -5011.9624, 14.1762, 46.0579),
                progress = {
                    duration  = 6000,
                    label     = "Stretching...",
                    canCancel = false,
                    disable   = {
                        move   = true,
                        combat = true,
                    },
                    anim = {
                        dict = "mini@triathlon",
                        clip = "idle_e",
                        flag = 7
                    },
                }
            },
            step2 = {
                coords = vec4(5197.6641, -5009.8486, 14.2756, 39.5841),
                progress = {
                    duration  = 6000,
                    label     = "Stretching...",
                    canCancel = false,
                    disable   = {
                        move   = true,
                        combat = true,
                    },
                    anim = {
                        dict = "mini@triathlon",
                        clip = "idle_f",
                        flag = 7
                    },
                }
            },

        }
    },

    -- Add as many therapy locations as you want
}
